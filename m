Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431153;
	b=0qhYyMtddx//FrC4BFrl0khvIqjdc6N3IUbPfpVN/AkcFeE0Fd+YNMRnKTR3ZhBP5NLO
	 kcfJVxCOraiNTRZxIxa92fdw7AXP7/eTwzQ/+zSnenfbRs54jvM3BsKTxQHsBkQ6DFpyM
	 PS1LRazFwgqnlqwZ8VQG8+GCyvs/V9ofxFW0/PGXD/nM/gGAfWAUl2x83j1Scl+H1f2gU
	 MlLn478hfah24Jc7WmXphMilZQ53bBhcl3wYcT9O8Jesewz95qZ0/GpJURF0lPRYYG/UK
	 S4UYFhpoll/1jUcmgZwfcUAs9NF5DphxiAqFKxbKLCSXujhnf6KxYBMd8Ulle/CDDeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=YS/XS0nbo+GZTp2WOWxtbd0oze5OX2sDrpDhcYUyVe4=;
	b=QvkKX2cjQsRB8/CABqC69JhG7Geu5LHjGfrCNgbC2dV/iEHwaYEK7NQBLyxsj+KdrNsf
	 hlPNLvNU5EdefNfhWWWIO52e2uinmhF++DVFVfwy64u7eBmOw2y+/Ydx9eYPrc+C5ScNf
	 5v4pvf8pULg0zpll+bwYwfW8v0HelwRSD15VPcn2uE12AlKQ3sRYClbCuF1KM70g9PHjH
	 fa2VITELJTwgOFHvVYZ2IFVt1PgqjOpEazZf+aPrbkhZdPBkemnSu0Y9jCV8VNoDPjVli
	 CKd95TqzCU8aK9j9SWX+IHmSj2Uzn9f+r65Rd0btFFOJJf1ETsTNvj1gDjPi+y1vNdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="fyJ0I/16";
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4D6606A685
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 00:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D4D6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fyJ0I/16
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0578f1d51so20761015ad.3
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 16:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431153; x=1797035953; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YS/XS0nbo+GZTp2WOWxtbd0oze5OX2sDrpDhcYUyVe4=;
        b=fyJ0I/169Tyaoo5I8irGs0VNxpA4nGk/mCQO4IPYwnLllNPIjASnSv89K8T528XYZN
         PSjAdLxTUzxcPcox5wWRYZ43s9WyzkvDcdRFwJsj1+X2+OZ+SrfowhjP9t6fBAXxTGm5
         9VCHJn6T5xwz1drwCUvjYqcn/jSbUU47vp9qxTORidAtds+TbF/iW6K/OpDOKMo7gVZB
         BTIwfC5nsZhK/VSnbF5wvKYOCJgNobQICJyGJQDeVKYwT6zQDdyxk9AFdtZ7zDkII1Bh
         1+feqRBUKVwDjGju5HxTUK4xPHY+kt7trglINueU5GygCRuZwt8ZOzKaiquz/idJZ54+
         9skA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431153; x=1797035953;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YS/XS0nbo+GZTp2WOWxtbd0oze5OX2sDrpDhcYUyVe4=;
        b=xuT9T3br0dHLYRK350tAbTm2SNA2/Q3Ok3G+pq2kx7ISaZDbu56xFrNkM1gwgUfFf6
         QKcqkXiVGjHTiN6bWkWpVRkGJmSQW6EG9BmVy1TZ9faFeaON5iDUt/7ODJYMdiFsJEE/
         To6BItFlsQ0HuRyzuJW+sboKELzeld8BGPypQQHF54zOhXFC8CLarpHobxK9xBObw2y/
         q8d0W1P7DfuPgDXj6Q7ScUoEBGwi4lHLDHyoURo+q1DuvgiruwWhmtIU+MV7YlA6NAQ4
         gYMEik5siAjyNyPCny9m/qU9pZGfrNKRl8ibyvtja8UTVfrkz0h4yXaX2BxVfATupZjV
         1mWQ==
X-Forwarded-Encrypted: i=1; AL+hErGui9Jd5/lSR3vAuho/0T6nS/mO6lzVbtzg6JBz0nsD/ueVvs5q4mDLkOzOomE/CpakqRRstsnhwHE0DPX+DS8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwIMpXx6daXC+jn+NuV3Fe/IYDUgDaQUGRRrYUkVmktPQdJ1Pl
	+giG0ORONMluWNp4P6i0T99TbtFOmOdTNf/SAQGmpXJa4m27eMLXazBeB9nD+58nuDa3UcPKvUs
	PxqcXaQ==
X-Received: from plcn1.prod.google.com ([2002:a17:902:d2c1:b0:2f0:4582:3a74])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e847:b0:2ed:352d:c619
 with SMTP id d9443c01a7336-2f1ba1f1085mr38693525ad.46.1796431152427; Fri, 04
 Dec 2026 16:39:12 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:39 +0000
In-Reply-To: <20261205-tdx-selftests-ii-v1-0-dd9f6b6fe20c@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261205-tdx-selftests-ii-v1-0-dd9f6b6fe20c@google.com>
X-Developer-Key: i=wyihan@google.com; a=ed25519; pk=cRi0fKzS5BMxlHyHY2pJv3w/1zcgfYKr6EYGYppdMYc=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=2552;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=rqXxEfzcyO0jQ1VfihudlFviHbYlpWM4J3VQWYqUU2A=; b=TKrH7wq1InZyMjFtqzrfyCZjQqk2ZKLaD8y26N7bKJVuqm3ObIaE9sQUIkL6f8DCvMOO+RhBY
 LmYcMJ1XM7sA7rta9dn5OyJ6sJXafrkXCo60BmIxjhGJ+G1yuwV1ppw
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-4-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 4/9] KVM: selftests: TDX: Add TDX IO reads test
From: Lisa Wang <wyihan@google.com>
To: Ackerley Tng <ackerleytng@google.com>, Binbin Wu <binbin.wu@linux.intel.com>, 
	Chao Gao <chao.gao@intel.com>, Chenyi Qiang <chenyi.qiang@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Erdem Aktas <erdemaktas@google.com>, 
	Ira Weiny <iweiny@kernel.org>, Isaku Yamahata <isaku.yamahata@intel.com>, 
	Kiryl Shutsemau <kas@kernel.org>, linux-kselftest@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
	"Pratik R. Sampat" <pratikrajesh.sampat@amd.com>, Reinette Chatre <reinette.chatre@intel.com>, 
	Rick Edgecombe <rick.p.edgecombe@intel.com>, Roger Wang <runanwang@google.com>, 
	Ryan Afranji <afranji@google.com>, Sagi Shahar <sagis@google.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, Xiaoyao Li <xiaoyao.li@intel.com>, 
	Andrew Jones <andrew.jones@linux.dev>
Cc: Jeremiah McReynolds <jmcrey@google.com>, kvm@vger.kernel.org, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, x86@kernel.org, Lisa Wang <wyihan@google.com>
Content-Type: text/plain; charset="utf-8"

From: Sagi Shahar <sagis@google.com>

The test verifies legal and illegal IO reads from the guest.

Signed-off-by: Sagi Shahar <sagis@google.com>
Co-developed-by: Lisa Wang <wyihan@google.com>
Signed-off-by: Lisa Wang <wyihan@google.com>
---
 tools/testing/selftests/kvm/include/x86/tdx/tdx.h |  7 ++++++
 tools/testing/selftests/kvm/x86/tdx_vm_test.c     | 27 +++++++++++++++++++++++
 2 files changed, 34 insertions(+)

diff --git a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
index 9c2d7dc09050..1419c457c719 100644
--- a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
+++ b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
@@ -16,6 +16,7 @@
 #define TDVMCALL_STATUS_INVALID_OPERAND		0x8000000000000000ULL
 
 /* TDX hypercall direction arguments */
+#define TDVMCALL_IO_READ			0
 #define TDVMCALL_IO_WRITE			1
 
 u64 __tdvmcall(u64 fn, u64 r12, u64 r13, u64 r14, u64 r15, u64 *out_r11);
@@ -26,4 +27,10 @@ static inline u64 tdx_io_write(u16 port, u32 size, u64 data)
 			  NULL);
 }
 
+static inline u64 tdx_io_read(u16 port, u32 size, u64 *data_out)
+{
+	return __tdvmcall(TDVMCALL_IO, size, TDVMCALL_IO_READ, port, 0,
+			  data_out);
+}
+
 #endif /* SELFTEST_KVM_TDX_TDX_H */
diff --git a/tools/testing/selftests/kvm/x86/tdx_vm_test.c b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
index 07bfaad422fe..02b317371f61 100644
--- a/tools/testing/selftests/kvm/x86/tdx_vm_test.c
+++ b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
@@ -66,6 +66,33 @@ TDX_TEST(verify_td_io_write, guest_io_write)
 	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
 }
 
+static void guest_io_read(void)
+{
+	u64 data = 0, ret;
+
+	ret = tdx_io_read(TEST_IO_PORT, sizeof(TEST_IO_DATA_VALUE), &data);
+	GUEST_ASSERT(!ret);
+	GUEST_ASSERT_EQ(data, TEST_IO_DATA_VALUE);
+	ret = tdx_io_read(TEST_IO_PORT, 8, &data);
+	GUEST_ASSERT_EQ(ret, TDVMCALL_STATUS_INVALID_OPERAND);
+	GUEST_DONE();
+}
+
+TDX_TEST(verify_td_io_read, guest_io_read)
+{
+	struct ucall uc;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_EQ(vcpu->run->exit_reason, KVM_EXIT_IO);
+	TEST_ASSERT_EQ(vcpu->run->io.port, TEST_IO_PORT);
+	TEST_ASSERT_EQ(vcpu->run->io.size, sizeof(TEST_IO_DATA_VALUE));
+	TEST_ASSERT_EQ(vcpu->run->io.direction, TDVMCALL_IO_READ);
+	*(u32 *)((void *)vcpu->run + vcpu->run->io.data_offset) = TEST_IO_DATA_VALUE;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
+}
+
 int main(int argc, char **argv)
 {
 	TEST_REQUIRE(is_tdx_supported());

-- 
2.56.1.915.g69d5ec7298-goog

