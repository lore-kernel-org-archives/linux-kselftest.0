Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431152;
	b=Tz06NbrHevcNn1pGKjnLNJxlplZmzGB5HjxoKtpA+EICkTA7Ljf5HmwZWawOWT+2ec/Z
	 RXxm8pq+A3FXWTm+Z4+t1VFv03oVauY9z6BoTkLuMVIVlw1TTwlOTcaXJTYp+FX1ggOud
	 9J4e4vDDu2mFamlgleZpf9Kh21UPY6U9uRonUHB/6z8KzD42CuDR2s1am6ye2oeY+GLcv
	 gmviTdV3qjLQPEGsKPiVsppx+t5jXOchyVL6Wba333cn6ESLL0uNb7OeDJ5P3W6hctgNn
	 /YumS96nodYOVqZMOkKMZX/1wMGtYNp78FFUtoLdcyv8SV0h8wKlIutm/vUVKyV9Stg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Cd5O6tyCwNOFOutsxU99NFlu7EEebRpzLbprMK29z5o=;
	b=k3iXdfopfKhBhctu6ubQOapN9l5/iq1zUAxvyROj1zKXcdoCfrAvh7xAjJUGZsIDaX52
	 3HzpcLc+OeXj4niFB7Uah2Tx8F1//S/FHWj8bcQ0I+jG+cZLTHF6WxPgSRE2+M6o72aRF
	 j3gfNlUIXLcMjgDPm+SZy3nK7b/wOyGFtBZadqE/tG89rgvvnP4WFbDlLaeKvApAKsww0
	 WY3IrFt8qBnJJHWfiwn/TncPXwQ5egxG/LrSudGaP2uuo33kjS0EzXxTwL/TJLY5lEeTL
	 EVuKXqbxWLKFP0UEwid8DIuDQpN6mXQQ0gmkVAMm7pB7G1ukbKhpCI+fgvY8WaFm5iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IjoRXMnT;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7375606A68F
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 00:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7375606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IjoRXMnT
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2edd25534afso14124965ad.2
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 16:39:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431151; x=1797035951; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cd5O6tyCwNOFOutsxU99NFlu7EEebRpzLbprMK29z5o=;
        b=IjoRXMnTNlY0hlZsKDtivErZ4jGWi5WjHC+SvG7kJ6srJqxvBxQUNWHabiYLktVl1X
         HOZANO3cA+NwIyYxDikvcNVLGY5eN/zcbsBMsVnw5pvNuCJLIWAioEgR/KrSg5TMKh0h
         Tpw4jX2GgkWaCdO0+NsNxZD/Gojg9vu37vz1EH2acPVZcJKIhCtKeAfAo/CRnhlvUDTq
         XdxgzCqTu9LJ2BdHnBzMC2m/sQu/f0TexrJ5WSwXBcDA2ttAluXoJ2f/emkqj8aQ+0zs
         KL0XHHFyLgidBLMZzK/zKAlOoy4efHwNKebnmRgTWeT2ZN/Lb+Otj2bGlZUp+P0hs3Dm
         9ecw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431151; x=1797035951;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cd5O6tyCwNOFOutsxU99NFlu7EEebRpzLbprMK29z5o=;
        b=Ddqjn7+G8XYU4yfzKUWAuI3uNP+7T6VH4XGHXTQrHS8zZ0r7vYcBeQvN2l2JoxuGHh
         0t/nUQSglNE+YlXWPvBV8XUU4gF51IxjPv+xL6+5c370gvnY6tZGnUMDxFbn4bVXVnCN
         fw0ZNLFpv9/AXBDeHxLsG0Qi+XYexaPBzRRoIjBsAO3ItL7e5594rngvbCfim8fC2nrf
         SoS32WrHvwOSjX9y7wrbPr2oLRqp/pifdgubRWaYK3mfb8Z1kEHJnUb5cXklHpuZHM8I
         EJXBIHydq9ZyxKgiWeo90TIb2TWZGhnATshsAbNtOP8rVIxGlzbU9L5V/nUQ1YyynG3Z
         Pl6w==
X-Forwarded-Encrypted: i=1; AL+hErGcYAR8RfPkEkBBTM9nYZzHVAnQQ/OeA0uypHbeFKxDPKAQnWUBM5XcQoVsnLW/gUl7/AKRRS/1nR7RsKRts+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/CM2dPE1AQBPxeixOXVT3lHGLMNHXV5gLBI4WFVxljv4v0/Bi
	RFvxoKJgmE6eek2I7/gAkCLFkiGbma1NeddOSseRxq/8qckk3CIedx1HPuHHoGibOLrqxxh7uwB
	+H594sQ==
X-Received: from plrf5.prod.google.com ([2002:a17:902:ab85:b0:2f0:424a:82c6])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:cec2:b0:2f0:2361:6da1
 with SMTP id d9443c01a7336-2f1b9d19fe6mr36337345ad.0.1796431150830; Fri, 04
 Dec 2026 16:39:10 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:37 +0000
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=3083;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=Qy0Tn7rGNn5s9zBqavlq1/HvLjXz7g22BublE+xiRJ8=; b=IYrR7aO7bnSeLe34Ti+LxYXcNXPHlCen2t+ezjgSLVvXe/IvwIh7LflXllqh7FkhRPGS9zcw4
 igzRMoakk/aDM9Oan4CIAqUeT0XQHM7A25hWMnbM93VfJrY9Jq1+q3p
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-2-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 2/9] KVM: selftests: TDX: Add TDX IO writes test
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

The test verifies legal and illegal IO writes from the guest to the
host.

Signed-off-by: Sagi Shahar <sagis@google.com>
Co-developed-by: Lisa Wang <wyihan@google.com>
Signed-off-by: Lisa Wang <wyihan@google.com>
---
 tools/testing/selftests/kvm/include/x86/tdx/tdx.h | 12 +++++++++
 tools/testing/selftests/kvm/x86/tdx_vm_test.c     | 33 +++++++++++++++++++++++
 2 files changed, 45 insertions(+)

diff --git a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
index 9982aaaba885..f99f4f63407a 100644
--- a/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
+++ b/tools/testing/selftests/kvm/include/x86/tdx/tdx.h
@@ -5,12 +5,24 @@
 #include <linux/types.h>
 
 /* TDX hypercall Leaf IDs */
+#define TDVMCALL_IO				30
 #define TDVMCALL_GET_TD_VM_CALL_INFO		0x10000
 #define TDVMCALL_MAP_GPA			0x10001
 #define TDVMCALL_GET_QUOTE			0x10002
 #define TDVMCALL_REPORT_FATAL_ERROR		0x10003
 #define TDVMCALL_SETUP_EVENT_NOTIFY_INTERRUPT	0x10004
 
+/* TDX hypercall Status Codes (returned in R10) */
+#define TDVMCALL_STATUS_INVALID_OPERAND		0x8000000000000000ULL
+
+/* TDX hypercall direction arguments */
+#define TDVMCALL_IO_WRITE			1
+
 u64 __tdvmcall(u64 fn, u64 r12, u64 r13, u64 r14, u64 r15);
 
+static inline u64 tdx_io_write(u16 port, u32 size, u64 data)
+{
+	return __tdvmcall(TDVMCALL_IO, size, TDVMCALL_IO_WRITE, port, data);
+}
+
 #endif /* SELFTEST_KVM_TDX_TDX_H */
diff --git a/tools/testing/selftests/kvm/x86/tdx_vm_test.c b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
index 6ab8ad52bd4e..07bfaad422fe 100644
--- a/tools/testing/selftests/kvm/x86/tdx_vm_test.c
+++ b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
@@ -3,6 +3,7 @@
 #include "processor.h"
 #include "kvm_util.h"
 #include "tdx/tdx_util.h"
+#include "tdx/tdx.h"
 #include "ucall_common.h"
 #include "kselftest_harness.h"
 
@@ -33,6 +34,38 @@ TDX_TEST(verify_td_lifecycle, guest_code_lifecycle)
 	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
 }
 
+#define TEST_IO_PORT		0x50
+#define TEST_IO_DATA_VALUE	0xABCDBABA
+
+static void guest_io_write(void)
+{
+	u64 ret;
+
+	ret = tdx_io_write(TEST_IO_PORT, sizeof(TEST_IO_DATA_VALUE),
+			   TEST_IO_DATA_VALUE);
+	GUEST_ASSERT(!ret);
+	ret = tdx_io_write(TEST_IO_PORT, 8, TEST_IO_DATA_VALUE);
+	GUEST_ASSERT_EQ(ret, TDVMCALL_STATUS_INVALID_OPERAND);
+	GUEST_DONE();
+}
+
+TDX_TEST(verify_td_io_write, guest_io_write)
+{
+	struct ucall uc;
+	u32 port_data;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_EQ(vcpu->run->exit_reason, KVM_EXIT_IO);
+	TEST_ASSERT_EQ(vcpu->run->io.port, TEST_IO_PORT);
+	TEST_ASSERT_EQ(vcpu->run->io.size, sizeof(TEST_IO_DATA_VALUE));
+	TEST_ASSERT_EQ(vcpu->run->io.direction, TDVMCALL_IO_WRITE);
+	port_data = *(u32 *)((void *)vcpu->run + vcpu->run->io.data_offset);
+	TEST_ASSERT_EQ(port_data, TEST_IO_DATA_VALUE);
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

