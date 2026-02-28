package service;

import entity.Product;
import entity.User;
import entity.Vendor;
import enums.Status;

import java.util.List;

public interface VendorService {
    public void saveVendor(Vendor vendor);
    Vendor vendorLogin(String email, String password);
    public List<Vendor> getPendingVendors();

    void updateVendorStatus(int id, Status status);
    public Vendor findByEmail(String email);
    int getTotalVendors();
    int getPendingVendorCount();
    int getApprovedVendorCount();
    List<Vendor> getRecentVendors();
    void approveVendor(int id);
    void rejectVendor(int id);
    List<Vendor> getAllVendors();
    void deleteVendor(int id);

}
