Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871047;
	b=cbXS9wKIGGeF7h9xcGHNvh2LLAtUQbsc18Dr3ab1nBglSSl7dUGCJftal67j+YTvcMwj
	 sd86Gwynzl/oLAjkh34O8VZHhaRwWR5GMeR8tU8frfbmImuVqLFnA5Voi7+CS6yLhwm2j
	 NFfKvB+V0dz68+OPXwMZobhDzExgoaEfqc0ea49M/0cYdjYax64xJeivEaMJXflsLWgnV
	 8tAp+sMjnO/IIRf87pMB9QSXkCk7k9VR2YgqJdPxfSkKVGoP/joOSr7oEgYZPemKlU3h2
	 LHKyy3va5+WNENMaeP05/E9z/q3m68nZOafdh4jwXi3xyjHFxMVNRrScavY6dKt0/FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ql8dIxnr6pASaq9x4n/eWB9DywZJpkEscdEuW+75HZY=;
	b=QDi+gParCbo+V6V5SQRhtgLyDTw67WifvB6Ebyhn6vKBiZRFrMTqZS3e0zr4baFuc91x
	 BB0bls0xUIC70fyIrDTfVsSERfjH2fdZ3MYjZbitt+a2MYTCprAo7qsJF1O0+ZGmfqrT5
	 HDc66BM6zw8wym3LRUkjw+4BV/JepLEt2Ss6xwMSr/3gc3okop7IQ8fJi0EiMDmHgNE6r
	 WSQJfhuh2BajlIPh+brdNn9tOUUWVbtXQFJh7vJZI9YAiPk/8c6CNBcglDu4Md0WmSp8x
	 AO+lRcJ4J8ueazhajIyfNOBdbfwIMx/2lP5D1ulxIoDCud2VGwmsTqOOLzwlrHVoj+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jbC/ckLN";
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991A0606A330
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 16:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 991A0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jbC/ckLN
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94b098d8ce5so318570485a.3
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 08:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871046; x=1798475846; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ql8dIxnr6pASaq9x4n/eWB9DywZJpkEscdEuW+75HZY=;
        b=jbC/ckLNoSxccYA4NkSd+zooJoPn9nr5RGM7aN1EbW4LAjqgetivVxnBihC8kplEZz
         jIqxgZn8kQEVDaneF6sqWsGO1vx/NU95EdS0L9Kp3RHWL8aarcrKzV5Ao6STxRcVqaJQ
         dIwcEuzHRa7P4+0HOEfrIJtb57tKEY35LQ/ujYqoK2CE5c1ra7uMi87mi7Yg+NTwCZZ4
         jbCBAh+udppAfCWuPm6UwZjV28w+177/sFIgkP7xbaYi66FSsdYn3yHaAkAohzuAteSw
         KxhwJuw/ymQH5dd7mZRVE37M/IVb88cQ7OgWdxck+H+JWIR5EaIsOEL1xwxnKc+f8SS+
         HZzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871046; x=1798475846;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ql8dIxnr6pASaq9x4n/eWB9DywZJpkEscdEuW+75HZY=;
        b=m2dYxEFxtS28DkGHFm6c15ZZ5qrXmbtj+HL7vEEQFdBPp3NrwI2QRrqo59ZZAfzIGe
         VLjsDWqdBLP5yEEXJ/W/qlKcSee/IDHmHcyBz2BFWT5hmPumFW3QmxRfxDa0sMJC22Yc
         4k47JUNs3Od3SkQndN8sbNSgcOUjnnsDJbrYjw07g9oNPF/2utA5SclTc3xTuVTGU5Fl
         zHPzZ3vZwfPHUBWQWfKCGxoXt8554aHmhoSKq0+z5RwUgrB4w7ZbgEOZoMNzbpSa1gkN
         pL5hTvamLItJd+3jVy9bKqtlcWhTbkZmywq4jtgFRahdO0QGv0jtZi6xzOm9wKPFZ9QB
         G1QA==
X-Forwarded-Encrypted: i=1; AL+hErG8zarcEtTDEPbRLLU8u5QWAGWsNEoiZh9Yt9U2wzTXRe16yBJy+41UA/ITs+L8lceHStM4HKS1AFC0nEHVWLM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPdyzLAWdmu7Typj6CnEqBIKYfW29aHbxeslllj3/gR/SLTQTc
	QSrpOB1m+zLAquFyLxWJW4ZF7QoQyjCVYP4aNI1RwXUqCeAKyLu0NJAs
X-Gm-Gg: AZFdTZeokargFWEYoVv5/eR54X7OHAcFpyql9hv4LLcnU+4My7QbKis+xBSDRazMRHG
	SYD8fkDRHTkoqEcTikCrXkSGRHb+ZVN3NtPoOjndkjYTrF0Z9mwLyh64UzZqtifyQtZvzRbInLi
	hO/+KRZiAZfRGuB36Vd/ZVwO1BnZ82aGg3zwWHbMSNe1Ieeh7u2gJSKvi6gi1zDqGHLsX4XCVNJ
	zznjfpTpRwmyn9V98IRdnGIVFg1efzEYF0bzG4tKKfSjIL32CGwqLB/4T27sUb8yQEG3gFO/Fnc
	EkasT6EU0gp5M8SyPjeFNXw0mA0kXJYvaKRbTU8oVwpu+QegulBI3H7tElqRse7nqZSiabN9IfQ
	bmBC54Jrn+vv8+k8b8ERrXkgVnLSTRHvI4VbKhB2L2i9qeWdxIFMxxZaL1M1N294TaLMNonlRIQ
	NbZiFawx7BC2+j5bwOpdNIfa2ON/OLiG7bA54BASiNWBXvn3XESRjnXEfRaJ3/OEIr50/AsY5PF
	+VLlvkhw3wqOjoFkuuBqpEndfPkSuaipHnjLN/gAQ4lSIJns5cw4SZRjQy+IE2FerHwfMFW9Lim
	qImbv6xgPprZ4VCE3rgeqbP4lyvrdseN3mQxUwt+ioEVsIu9z2A0Eg4VMrLXXl+kKRw9HmCwW4P
	nju3SXQog/VgnHF8nIeoRNpnJXbCB6GBOHXRBpiT48mitaNm9
X-Received: by 2002:a05:620a:1a0a:b0:953:72f6:2be1 with SMTP id af79cd13be357-95372f62ecemr900706085a.42.1797871045364;
        Mon, 21 Dec 2026 08:37:25 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-954c98c3c34sm166569185a.0.2026.12.21.08.37.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 08:37:24 -0800 (PST)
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
Subject: [PATCH 2/2] iommufd/selftest: Test dirty tracking for DMABUF areas
Date: Tue, 22 Dec 2026 00:37:02 +0800
Message-Id: <20261221163702.61407-3-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261221163702.61407-1-fanjingbo1@gmail.com>
References: <20261221163702.61407-1-fanjingbo1@gmail.com>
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
areas. Before and after revocation, verify that NO_CLEAR and clearing
reads report the dirty RAM pages and omit the DMABUF pages, reading
the DMABUF alone returns an empty bitmap, and re-enabling dirty
tracking clears RAM dirty bits.

After revocation, also verify that queries extending past the last
RAM area or into an unmapped hole immediately after the DMABUF still
fail with EINVAL.

I used AI tools including Codex to draft and review this test and
commit message, and verified it with the IOMMUFD mock driver under
QEMU/KVM.

Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 tools/testing/selftests/iommu/iommufd.c | 166 ++++++++++++++++++++++++
 1 file changed, 166 insertions(+)

diff --git a/tools/testing/selftests/iommu/iommufd.c b/tools/testing/selftests/iommu/iommufd.c
index 964df8f73..a1d33c9e1 100644
--- a/tools/testing/selftests/iommu/iommufd.c
+++ b/tools/testing/selftests/iommu/iommufd.c
@@ -1627,6 +1627,172 @@ TEST_F(iommufd_ioas, dmabuf_revoke)
 	close(dfd);
 }
 
+TEST_F(iommufd_ioas, dmabuf_dirty_tracking)
+{
+	size_t buf_size = PAGE_SIZE * 2;
+	size_t total_size = buf_size * 3;
+	__u64 iova = self->base_iova;
+	__u64 out_dirty = 0;
+	__u32 hwpt_id;
+	union {
+		__u64 u64;
+		unsigned long ul[sizeof(__u64) / sizeof(unsigned long)];
+	} bitmap;
+	/*
+	 * IOMMU_TEST_OP_DIRTY copies DIV_ROUND_UP(length / page_size, 8) bytes
+	 * into a kernel unsigned long bitmap and skips zero bits. Pass a full
+	 * word-sized range so big-endian hosts copy the full bitmap.ul words.
+	 */
+	size_t set_dirty_size = sizeof(bitmap.ul) * BITS_PER_BYTE * PAGE_SIZE;
+	unsigned int i;
+	int dfd;
+
+	if (!variant->mock_domains)
+		SKIP(return, "Skipping test without mock domains");
+
+	test_cmd_get_dmabuf(buf_size, &dfd);
+
+	/* Map [RAM, DMABUF, RAM] contiguously to test mixed ranges */
+	test_ioctl_ioas_map_fixed(buffer, buf_size, iova);
+	test_ioctl_ioas_map_fixed_file(dfd, 0, buf_size, iova + buf_size);
+	test_ioctl_ioas_map_fixed(buffer + buf_size, buf_size,
+				  iova + buf_size * 2);
+
+	test_cmd_hwpt_alloc(self->device_id, self->ioas_id,
+			    IOMMU_HWPT_ALLOC_DIRTY_TRACKING, &hwpt_id);
+	test_cmd_set_dirty_tracking(hwpt_id, true);
+
+	/* Mark every page dirty, including the active DMABUF area */
+	bitmap.u64 = 0;
+	for (i = 0; i < 6; i++)
+		set_bit(i, bitmap.ul);
+	test_cmd_mock_domain_set_dirty(self->fd, hwpt_id, set_dirty_size, iova,
+				       PAGE_SIZE, &bitmap.u64, &out_dirty);
+	ASSERT_EQ(6, out_dirty);
+
+	/* NO_CLEAR reports surrounding RAM and skips the active DMABUF */
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, total_size, iova,
+				  PAGE_SIZE, &bitmap.u64,
+				  IOMMU_HWPT_GET_DIRTY_BITMAP_NO_CLEAR);
+	/* Beware ASSERT_EQ() is two statements -- braces are not redundant! */
+	for (i = 0; i < 6; i++) {
+		ASSERT_EQ(i < 2 || i >= 4,
+			  test_bit(i, bitmap.ul));
+	}
+
+	/* Clearing read still sees RAM dirty, skips DMABUF, then clears RAM */
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, total_size, iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	for (i = 0; i < 6; i++) {
+		ASSERT_EQ(i < 2 || i >= 4,
+			  test_bit(i, bitmap.ul));
+	}
+
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, total_size, iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_EQ(0, bitmap.u64);
+
+	/* Querying the active DMABUF area alone succeeds with zero bitmap */
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size, iova + buf_size,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_EQ(0, bitmap.u64);
+
+	/* Re-enabling dirty tracking with active DMABUF clears RAM bits */
+	bitmap.u64 = 0;
+	set_bit(0, bitmap.ul);
+	set_bit(4, bitmap.ul);
+	test_cmd_mock_domain_set_dirty(self->fd, hwpt_id, set_dirty_size, iova,
+				       PAGE_SIZE, &bitmap.u64, &out_dirty);
+	ASSERT_EQ(2, out_dirty);
+
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, total_size, iova,
+				  PAGE_SIZE, &bitmap.u64,
+				  IOMMU_HWPT_GET_DIRTY_BITMAP_NO_CLEAR);
+	ASSERT_TRUE(test_bit(0, bitmap.ul));
+	ASSERT_FALSE(test_bit(2, bitmap.ul));
+	ASSERT_FALSE(test_bit(3, bitmap.ul));
+	ASSERT_TRUE(test_bit(4, bitmap.ul));
+
+	test_cmd_set_dirty_tracking(hwpt_id, false);
+	test_cmd_set_dirty_tracking(hwpt_id, true);
+
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, total_size, iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_EQ(0, bitmap.u64);
+
+	/* Revoking the DMABUF must not break dirty clear or bitmap queries */
+	test_cmd_revoke_dmabuf(dfd, true);
+
+	/* Querying the revoked DMABUF area alone also succeeds cleanly */
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, buf_size, iova + buf_size,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_EQ(0, bitmap.u64);
+
+	bitmap.u64 = 0;
+	set_bit(0, bitmap.ul);
+	set_bit(4, bitmap.ul);
+	test_cmd_mock_domain_set_dirty(self->fd, hwpt_id, set_dirty_size, iova,
+				       PAGE_SIZE, &bitmap.u64, &out_dirty);
+	ASSERT_EQ(2, out_dirty);
+
+	/* Positive control before re-enable clear with revoked DMABUF */
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, total_size, iova,
+				  PAGE_SIZE, &bitmap.u64,
+				  IOMMU_HWPT_GET_DIRTY_BITMAP_NO_CLEAR);
+	ASSERT_TRUE(test_bit(0, bitmap.ul));
+	ASSERT_FALSE(test_bit(2, bitmap.ul));
+	ASSERT_FALSE(test_bit(3, bitmap.ul));
+	ASSERT_TRUE(test_bit(4, bitmap.ul));
+
+	/* Re-enabling dirty tracking clears RAM dirty bits and skips DMABUF */
+	test_cmd_set_dirty_tracking(hwpt_id, false);
+	test_cmd_set_dirty_tracking(hwpt_id, true);
+
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, total_size, iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_EQ(0, bitmap.u64);
+
+	/* RAM dirty tracking across the revoked DMABUF still works */
+	bitmap.u64 = 0;
+	set_bit(0, bitmap.ul);
+	set_bit(4, bitmap.ul);
+	test_cmd_mock_domain_set_dirty(self->fd, hwpt_id, set_dirty_size, iova,
+				       PAGE_SIZE, &bitmap.u64, &out_dirty);
+	ASSERT_EQ(2, out_dirty);
+
+	bitmap.u64 = 0;
+	test_cmd_get_dirty_bitmap(self->fd, hwpt_id, total_size, iova,
+				  PAGE_SIZE, &bitmap.u64, 0);
+	ASSERT_TRUE(test_bit(0, bitmap.ul));
+	ASSERT_FALSE(test_bit(2, bitmap.ul));
+	ASSERT_FALSE(test_bit(3, bitmap.ul));
+	ASSERT_TRUE(test_bit(4, bitmap.ul));
+
+	/* Holes past mapped range or after a DMABUF must fail with EINVAL */
+	EXPECT_ERRNO(EINVAL,
+		     _test_cmd_get_dirty_bitmap(self->fd, hwpt_id,
+						total_size + PAGE_SIZE, iova,
+						PAGE_SIZE, &bitmap.u64, 0));
+	test_ioctl_ioas_unmap(iova + buf_size * 2, buf_size);
+	EXPECT_ERRNO(EINVAL,
+		     _test_cmd_get_dirty_bitmap(self->fd, hwpt_id,
+						buf_size + PAGE_SIZE,
+						iova + buf_size, PAGE_SIZE,
+						&bitmap.u64, 0));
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

