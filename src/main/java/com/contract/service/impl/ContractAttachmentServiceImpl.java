package com.contract.service.impl;

import com.contract.mapper.ContractAttachmentMapper;
import com.contract.model.ContractAttachment;
import com.contract.service.ContractAttachmentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.util.List;
import java.util.UUID;

@Service("contractAttachmentService")
@Transactional
public class ContractAttachmentServiceImpl implements ContractAttachmentService {

    @Autowired
    private ContractAttachmentMapper contractAttachmentMapper;

    private static final String UPLOAD_PATH = "uploads/"; // 实际部署时应配置为绝对路径

    @Override
    public List<ContractAttachment> findAttachmentsByContractId(Integer contractId) {
        return contractAttachmentMapper.findByContractId(contractId);
    }

    @Override
    public ContractAttachment findAttachmentById(Integer id) {
        return contractAttachmentMapper.findById(id);
    }

    @Override
    public void uploadAttachment(Integer contractId, MultipartFile file, Integer uploaderId) {
        if (!file.isEmpty()) {
            try {
                // 创建上传目录
                File uploadDir = new File(UPLOAD_PATH);
                if (!uploadDir.exists()) {
                    uploadDir.mkdirs();
                }

                // 生成唯一文件名
                String originalFilename = file.getOriginalFilename();
                String extension = originalFilename.substring(originalFilename.lastIndexOf("."));
                String filename = UUID.randomUUID().toString() + extension;

                // 保存文件
                File destFile = new File(UPLOAD_PATH + filename);
                file.transferTo(destFile);

                // 保存附件信息到数据库
                ContractAttachment attachment = new ContractAttachment();
                attachment.setContractId(contractId);
                attachment.setFileName(originalFilename);
                attachment.setFilePath(UPLOAD_PATH + filename);
                attachment.setFileSize(file.getSize());
                attachment.setUploaderId(uploaderId);
                contractAttachmentMapper.insert(attachment);
            } catch (IOException e) {
                e.printStackTrace();
                throw new RuntimeException("文件上传失败: " + e.getMessage());
            }
        }
    }

    @Override
    public void deleteAttachment(Integer id) {
        ContractAttachment attachment = contractAttachmentMapper.findById(id);
        if (attachment != null) {
            // 删除文件
            File file = new File(attachment.getFilePath());
            if (file.exists()) {
                file.delete();
            }
            // 删除数据库记录
            contractAttachmentMapper.delete(id);
        }
    }

    @Override
    public String getAttachmentPath(Integer id) {
        ContractAttachment attachment = contractAttachmentMapper.findById(id);
        return attachment != null ? attachment.getFilePath() : null;
    }
}