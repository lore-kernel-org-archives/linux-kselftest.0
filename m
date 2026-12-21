Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894902;
	b=efBqyyAKZcwS9rEknEicimAlHcxgP+6PaR0gVlB3P3WglK3/soZzxMQOaN+FIRYFHPFR
	 JdFguim9/SJ4gEBRB1rj5UEsIDGE3GQdX1Dsa6/aWeopMnPQyvSyO7C0SoOIL/dEqYOOm
	 m3OSgp6VAUxd6u5sR1UhyaGtJakurvYDobpZ2Ez7ZdlD0sy0IIKhzEXEDQDhh/R6vFVjt
	 N6v1hRocxR2+7XnNjnt6MM4VbehHyawk399kpiOkQgc8sDIi+Gdvy3NnmJQJUA/DfQF28
	 OGq7jzBx+WXyFG6slafu4arpHeZFiN0n6JzATJEVB91NUBZKncZ56wuA0BdnOerlh9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bVmqHVApmfBikJkY1TBCoHuwMLDdPz8uNRTo0a7/BK0=;
	b=0nDkxwkoe0afrhr3+ARysutdA7MujzR1J0u+9ZPtwt8QDzi7iBTul5wC3uxMh8yEaYh8
	 EMYVNwI/4ou6/FgvUnIIxWkreWWQQQUVx1mu8bBEmIhbbmlIB2D3+EueJFdNZfOsPUmgR
	 xGQMwz8f2Bn6pVoh1KzuWnwEFm7RfA485H4jt7H3GZMjW/XsSkbW97fYtR0m9VNe93bzI
	 av8dodDi6KDFmbFh5tE3Nzz7IUp7mJ+faYlcTBJ7lYeavVdIkqtLq9zTeAFioumUAdIGf
	 w3h0gyCeqYu2Y080lPB6oobcBIPRCGEvrxwLJobBeuFpc/T7hV2dvnRMXYptE+xUmyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCHiztT0;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389A3606A338
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 23:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 389A3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCHiztT0
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a2761c69fbso411202c88.0
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 15:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797894901; x=1798499701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bVmqHVApmfBikJkY1TBCoHuwMLDdPz8uNRTo0a7/BK0=;
        b=DCHiztT0lEB16kg6VWCWe2c1mz3a/vzSObJad88ral7yW3IaHOGbkiwFcszatIePCd
         AXSoj6XnjD5xBHi+a57CLTEBwNAbWu196ZaAcOhtVsbfVvwAATFAEVrplrfnwuy1NIL3
         DHNOig5mCn+r9RfFt4CpqIVKqVSgWWdnfZ9Y7bZbx36ga3BW5elrgH3EBhH/UfaLg47l
         cMaJHr2pWvhqVfwhzEqCMWhgUZNmEajTYYtqoyL/9aI+WZP0Wu7UCxLr2AalhSh5i0I+
         L9AkjC0iNnYHOtxgW0FKgDxh+kcwuKYyg+h/0UgkEWbKfcYJvNEVN3BzMr+7uj/n0LlM
         bL3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894901; x=1798499701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bVmqHVApmfBikJkY1TBCoHuwMLDdPz8uNRTo0a7/BK0=;
        b=Zptu0TCKFtiFFd+P0I3fILVDtpvkpkCNeeI02lodkf0UWQNAfxTU+/HM5UIjHFZNOA
         We2o90iooJOcackCyJwwBBVzyyhSZPeX9TGt+uGDRdIRAMWcR5GwAfEAwBwfuMoFIkq6
         g6aIm/OJmoQ7Iaq2m3ZiPOeiFSff4NRz/X2/L7TH3eI0y8nd8ysteVrlBZTcFJvLzDkh
         T6/6pVr8/bxaKNOhRGwW+0T/iU5zFnvYmXrBjIoA5TDvsRmRnTQggZ7Cf69Ma5Ndk8Nw
         P1KH7LMUI+gSwZkT0v+VL8luk8YLrWBkgGflPkYJqhFSP2ERhBKoPtbwN9YoVvhO5dgp
         peZA==
X-Forwarded-Encrypted: i=1; AL+hErGxdveba+uJUpEPTl1MBIIeiVnJRfu/+PZ26MPmunw+Y253a4Zqi44wClpuktH/Esv8ohcFWqu+dN+UhrDivp0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF21TgT2YbiJtYSNbmoZCo+mw6JRBjpEaFL14dzbqhU7K3kEhNa
	DxMhMF5FWoFTHbiUbSLQoFwVIr5KCJhhFrNFxOy7bSzD9+iNJv1W1dDn
X-Gm-Gg: AZFdTZeHvhkJjek+hFSrwBsHlh/L1kYI2zKcm0l+rkyiAJIW/ibYshNODTh9RGq831V
	IDEaS/bOXBxW1xCYDObDh5o1u0x2O5aXM9uMXlZeMDcY68DGktKHyY+Zk3sZP2aoeUPJ998/GJI
	qaB/A6zTl7RbG7eRww6Y7hAwqTUvNG8PyDoKHkgh8ulsq9vAOrXLcaQJYjj0PdbpXi+fYGVyOZv
	qLwi45+BPX7MWe4C2wAGCgQEE3FitqWsSghmWLabusorCBc4KrlzAG6auPySkxrLWPwCnWRZMsq
	OIzvzcLWdGwuAJBTJBmrIpRlVK7GuQWBKnsjwLNAGSkHAgUgc0XWlfDkB2+k23pk8CrMCeRgV4Y
	q1HXyEDuokQ9d49HxnxILp2XlGj9bF2EZZPG3aCcq4JozLoKmDx0SCFuFEHns2yubAVZ+fFlJrF
	MinX/u9QcVXhQEf4GdrGVzzGB0STjY5sg+9YPFpL41v6jlqRAKK3RqifTVcBGm/TkyiNgPOF3dR
	zTWX2xwt++y18pfbdqkN6fy9BS8kMu04bM7fqyQRQZkZA9tkNLvTs44mSNfFg+K+oqOImIrrFf/
	+hNMSHPuRMQcsjCpzq/U0yWJJii5I31LOL6/iispd8lzkvikQltfmHLPOraL+F/U68FMKLa+u2p
	wjL8QJklTcX0nSN3gzsnl+x5T1lo=
X-Received: by 2002:a05:701a:cb91:20b0:1bb:388e:31be with SMTP id a92af1059eb24-1c9b669b4dcmr121851c88.7.1797894901146;
        Mon, 21 Dec 2026 15:15:01 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm26716024c88.12.2026.12.21.15.14.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 15:15:00 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>
Cc: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Shuah Khan <shuah@kernel.org>,
	Nicolin Chen <nicolinc@nvidia.com>,
	iommu@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 2/2] iommufd/selftest: Test DMABUF dirty tracking
Date: Tue, 22 Dec 2026 07:14:43 +0800
Message-Id: <20261221231443.24389-3-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261221231443.24389-1-fanjingbo1@gmail.com>
References: <20261221231443.24389-1-fanjingbo1@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add a selftest exercising IOMMU_HWPT_SET_DIRTY_TRACKING and
IOMMU_HWPT_GET_DIRTY_BITMAP with a DMABUF mapped between two RAM
areas. Verify that surrounding RAM areas still report dirty bits,
and that before and after revocation, bitmap queries covering or
overlapping the DMABUF area fail with EINVAL while re-enabling
dirty tracking succeeds and clears RAM dirty bits.

I used AI tools to draft and review this test and commit message, and
verified it with the IOMMUFD mock driver under QEMU/KVM.

Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
Changes in v2:
- Update dmabuf_dirty_tracking to assert EINVAL on active and revoked
  DMABUF bitmap queries while keeping RAM tracking and re-enable checks.
- v1: https://lore.kernel.org/r/20261221163702.61407-3-fanjingbo1@gmail.com

 tools/testing/selftests/iommu/iommufd.c | 117 ++++++++++++++++++++++++
 1 file changed, 117 insertions(+)

diff --git a/tools/testing/selftests/iommu/iommufd.c b/tools/testing/selftests/iommu/iommufd.c
index 964df8f73..02c686388 100644
--- a/tools/testing/selftests/iommu/iommufd.c
+++ b/tools/testing/selftests/iommu/iommufd.c
@@ -1627,6 +1627,123 @@ TEST_F(iommufd_ioas, dmabuf_revoke)
 	close(dfd);
 }
 
+TEST_F(iommufd_ioas, dmabuf_dirty_tracking)
+{
+	size_t buf_size = PAGE_SIZE * 2;
+	__u64 ram0_iova = self->base_iova;
+	__u64 dmabuf_iova = ram0_iova + buf_size;
+	__u64 ram1_iova = dmabuf_iova + buf_size;
+	__u64 out_dirty = 0;
+	__u32 hwpt_id;
+	union {
+		__u64 u64;
+		unsigned long ul[sizeof(__u64) / sizeof(unsigned long)];
+	} bitmap;
+	/* Pass a full word-sized range for big-endian IOMMU_TEST_OP_DIRTY. */
+	size_t set_dirty_size = sizeof(bitmap.ul) * BITS_PER_BYTE * PAGE_SIZE;
+	int dfd;
+
+	if (!variant->mock_domains)
+		SKIP(return, "Skipping test without mock domains");
+
+	test_cmd_get_dmabuf(buf_size, &dfd);
+
+	/* Map [RAM, DMABUF, RAM] contiguously to test a mixed IOAS */
+	test_ioctl_ioas_map_fixed(buffer, buf_size, ram0_iova);
+	test_ioctl_ioas_map_fixed_file(dfd, 0, buf_size, dmabuf_iova);
+	test_ioctl_ioas_map_fixed(buffer + buf_size, buf_size, ram1_iova);
+
+	test_cmd_hwpt_alloc(self->device_id, self->ioas_id,
+			    IOMMU_HWPT_ALLOC_DIRTY_TRACKING, &hwpt_id);
+	test_cmd_set_dirty_tracking(hwpt_id, true);
+
+	/* Surrounding RAM areas report and clear dirty bits normally */
+	bitmap.u64 = 0;
+	set_bit(0, bitmap.ul);
+	set_bit(4, bitmap.ul);
+	test_cmd_mock_domain_set_dirty(self->fd, hwpt_id, set_dirty_size,
+				       ram0_iova, PAGE_SIZE, &bitmap.u64,
+				       &out_dirty);
+	ASSERT_EQ(2, out_dirty);
+
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size, ram0_iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_TRUE(test_bit(0, bitmap.ul));
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size, ram1_iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_TRUE(test_bit(0, bitmap.ul));
+
+	/* Queries touching an active DMABUF area must fail with EINVAL */
+	EXPECT_ERRNO(EINVAL,
+		     _test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size,
+						dmabuf_iova, PAGE_SIZE,
+						&bitmap.u64, 0));
+	EXPECT_ERRNO(EINVAL,
+		     _test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size * 3,
+						ram0_iova, PAGE_SIZE,
+						&bitmap.u64,
+						IOMMU_HWPT_GET_DIRTY_BITMAP_NO_CLEAR));
+
+	/* Re-enabling dirty tracking clears RAM while skipping the DMABUF */
+	bitmap.u64 = 0;
+	set_bit(0, bitmap.ul);
+	set_bit(4, bitmap.ul);
+	test_cmd_mock_domain_set_dirty(self->fd, hwpt_id, set_dirty_size,
+				       ram0_iova, PAGE_SIZE, &bitmap.u64,
+				       &out_dirty);
+	ASSERT_EQ(2, out_dirty);
+
+	test_cmd_set_dirty_tracking(hwpt_id, false);
+	test_cmd_set_dirty_tracking(hwpt_id, true);
+
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size, ram0_iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_EQ(0, bitmap.u64);
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size, ram1_iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_EQ(0, bitmap.u64);
+
+	/* Repeat after revoking the DMABUF */
+	test_cmd_revoke_dmabuf(dfd, true);
+
+	bitmap.u64 = 0;
+	set_bit(0, bitmap.ul);
+	set_bit(4, bitmap.ul);
+	test_cmd_mock_domain_set_dirty(self->fd, hwpt_id, set_dirty_size,
+				       ram0_iova, PAGE_SIZE, &bitmap.u64,
+				       &out_dirty);
+	ASSERT_EQ(2, out_dirty);
+
+	test_cmd_set_dirty_tracking(hwpt_id, false);
+	test_cmd_set_dirty_tracking(hwpt_id, true);
+
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size, ram0_iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_EQ(0, bitmap.u64);
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size, ram1_iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_EQ(0, bitmap.u64);
+
+	EXPECT_ERRNO(EINVAL,
+		     _test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size,
+						dmabuf_iova, PAGE_SIZE,
+						&bitmap.u64, 0));
+	EXPECT_ERRNO(EINVAL,
+		     _test_cmd_get_dirty_bitmap(self->fd, hwpt_id,
+						buf_size + PAGE_SIZE, ram0_iova,
+						PAGE_SIZE, &bitmap.u64,
+						IOMMU_HWPT_GET_DIRTY_BITMAP_NO_CLEAR));
+
+	test_ioctl_destroy(hwpt_id);
+	close(dfd);
+}
+
 FIXTURE(iommufd_mock_domain)
 {
 	int fd;
-- 
2.53.0

