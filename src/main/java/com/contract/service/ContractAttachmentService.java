package com.contract.service;

import com.contract.model.ContractAttachment;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

public interface ContractAttachmentService {
    List<ContractAttachment> findAttachmentsByContractId(Integer contractId);
    ContractAttachment findAttachmentById(Integer id);
    void uploadAttachment(Integer contractId, MultipartFile file, Integer uploaderId);
    void deleteAttachment(Integer id);
    String getAttachmentPath(Integer id);
}