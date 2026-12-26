Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265089;
	b=JP9QMxziQ8y9yYAy6qbvHyxnHBxdoum8o+IDUb3k34T34dfpGmYYB5lCvJN80gwOgPGh
	 5TIJKkRMFBupI7KgiCo3pAxg2NgBoQK7F2Cu7oSRtIEkWQHsZ7QzoIczLTCyQ4sSQXqcP
	 OW10y3RcXVVCYBxQn+LoIPujYdGI4sYES+7LF+KbWzwBoQKda32tlPqT/Ki704yX87/Yp
	 nECtsxynXh144OyjLyNwELg/04/LPI3s9+rqvEpWEspt1a7ZF3nFGxbI+Cdb3yU0PO4qG
	 GnWHZOJ66X5r/vAVWP0cz5x0/Ndd4vaZMFeR4ctntMcOcR9blJijRxV0pqokG271Hdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qwpj+5zrMoB+9h+RQV8AU/Tm7d9/ASySxczL/qZrkAo=;
	b=LopJIQxybgRfWh9npEK8mUaeoZfAVEeGeFzXCPOoOv7kyijMhLGWjLfKh6M9kbW4Clbu
	 psVzsz1IDl9t/ZXyJJzMifYSjSB/PEmTM65DOahlATjTJVQdZSPGy+WsXQQXUVjIcA/O4
	 jQ5herjTK6gVScxpkIwLI/w/95J4vmwEaUFQG5ozzRSid33zKk8noPejN5I/RIFBafxDd
	 wkmi8zgHhwokkWv/8Q+So2GIWjNOHrORBbRC7gIQiJ6vbw+9ew04iWppy2z+iSgoA7LlQ
	 1OFPtIbwVnx46DucW3pZKTgSNnr0h5GY/F2qcPpYTOhHOzoTdaKH/BAuLiUIO9NzycQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRopPr4D;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22389606A31A
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 06:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22389606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRopPr4D
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso2155568a12.0
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 22:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798265088; x=1798869888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qwpj+5zrMoB+9h+RQV8AU/Tm7d9/ASySxczL/qZrkAo=;
        b=mRopPr4D0OxNgR2yb9ak6JaftgWb+PTrpCSoVmPj7EkiBo547Rej02OY/joDHDb0YT
         QFSso5lskbBa1q3t/3Zb5JYEP/TX12nNAzZjfqK5FP0L5QkCLNdM1j1h0eg8zEFf0oCb
         d2dBYxClY2DecLzdNTsLVgxZa0EjNOz7Lh0Wdy4ucw6FHHzo6DK72uaa1svObA30SwDf
         UrAC6Af301DVndqCXJ6IFnn6RugsxYFTLQKKOYP0AYw/WyDvLyC95riPQ86XhU+hf38o
         iQbiDRgVI9MyUfHbgWP49MTnJUalsavdWoylaW4Z0S0/7oNzQuLKYx5QpYd71FDKqqAc
         sZHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265088; x=1798869888;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qwpj+5zrMoB+9h+RQV8AU/Tm7d9/ASySxczL/qZrkAo=;
        b=el0Nm+mpueOdKf8i08P8Av/CMe5YmhwUnWc0jflivURzxmeRXZu06V/2Yo+O34sduJ
         PZqYGGeaFiJoOJbaJmJbf9D1BwDQ8C8InUuftq2G7MEhbkXTyvZjNXycUcQ+fZlUcaT7
         efLVyhjGbb4G+xU84xcd4NgMljHaDiuT8Bomp+HnfbeM1gIqGwa53iubGK9gxW3iF5y0
         KNzjOjhNf+uVEhpZjUjR2NLaKaH0SGzQA0//5a/Vw4Bv1cGzC+b+75N0e5u0W9tE880v
         ZGwtVP+vYAlOzceDficxqhTNIDUDhjDN7gBxVkJUd+BZ+RkneFfq2FxD7/OdHpOaz7ec
         18wQ==
X-Forwarded-Encrypted: i=1; AL+hErF5Yk61lW4WG378fHxE01Dm9X0etcGTmZpn6sSM7//KL6Hsq8n5gkbUDyv1/wcVJP1Ny6B5cgg3fJJPaOGdGNU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUT7vcHP970Vll8WvmrVZRvVCxm86afEBz0yf4nYyRZebDnrPp
	y/YGalUs8cPV0E+e8Nw0vzaGgdfoET34Bl8ffHs+1hzkNUEI+Mn+UFPN
X-Gm-Gg: AZFdTZcjrIe3dKnryjrWxfwY73KlQgZa5MEvwD3ev6UtMQlme47JBqvsgUNvmbyRf0O
	i/hFK7MIkgfeeocc3tgK3COv4Bf4Qx5+pjWqyaKCBAzcMIkNpLVnIDKgNv/nhl8OtVq8TNCE2WJ
	XqAqprOjrzgFB+Q/JntPJqzAVjAJfTQgInmPLNw6w4zwUhXwhqvQxDo0n4eWu8weCVunrL3i9Yp
	HoQXZVkNlUlR8Em9KdBQYuFiYfOAcoazTxJfUYc/RMgNGO8wd3tOOUVEAflvY/DKZIWCGntxWMK
	11RvVzMGCowDYMYyNeeRRiL/fFBuRMMNCBbs9Kd6Fog68a+d2TMYfpr8oV0hFd7Q44zRd+qypns
	IP4Iz6vlrBvSRRwiIG7rptq7kG7DbG08Pme/kekXkA6Cl2vQJld67qaWdIRR2fZqftuCk7TJieR
	N7fUMy516FgEeeWOLxh3QEGb4U5ossM/EoOW2WQdkKs3hf1lDmxUSatqDzLulvG2p/2ugjbLRau
	90gIaQfBwZHXlgOUqIFj7klvSKxDqEXjpSNQ8MY7fJ5O3UbTKfSb6uT+Y7eWB2Sm5+xSFI7HloX
	bt3YEFFXd7bTsBt7gJ5uC091M2AvS9+96KpTl5A8sX3WiFLwus4fv44CgqBg07oR/NX3Ml9nDYp
	43S9zyEtA
X-Received: by 2002:a17:902:f651:b0:2f5:a149:efed with SMTP id d9443c01a7336-2f772300d4bmr107426715ad.55.1798265088318;
        Fri, 25 Dec 2026 22:04:48 -0800 (PST)
Received: from a-virtual-machine.localdomain ([218.194.32.161])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm109174725ad.34.2026.12.25.22.04.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:04:48 -0800 (PST)
From: "Yuhang.chen" <yhchen312@gmail.com>
To: Anup Patel <anup@brainfault.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Sean Christopherson <seanjc@google.com>,
	Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Quan Zhou <zhouquan@iscas.ac.cn>,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: selftests: Add a RISC-V read-only memslot test
Date: Sat, 26 Dec 2026 14:04:38 +0800
Message-Id: <20261226060438.1148541-1-yhchen312@gmail.com>
X-Mailer: git-send-email 2.34.1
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

RISC-V KVM supports KVM_CAP_READONLY_MEM, but its selftests do not
exercise guest accesses to a read-only memslot.

Add a test that reads and executes code from a read-only memslot, then
checks that a guest store exits to userspace as MMIO with the expected
address, direction, access size, and data. Resume the guest without
emulating the write and check that both guest and host observe the
original backing value.

Keep the host backing and the guest VS-stage mapping writable to
exercise the G-stage permissions enforced by the read-only memslot.

OpenAI ChatGPT drafted the test and changelog. OpenAI Codex reviewed
the test and verified it with an RV64 cross-build and KVM runtime
tests inside RV64 Linux booted by QEMU TCG.

Co-developed-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Quan Zhou <zhouquan@iscas.ac.cn>
Signed-off-by: Yuhang.chen <yhchen312@gmail.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |  1 +
 .../kvm/riscv/readonly_memslot_test.c         | 86 +++++++++++++++++++
 2 files changed, 87 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/riscv/readonly_memslot_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 6e70ee45854e..927a83a75d09 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -249,6 +249,7 @@ TEST_GEN_PROGS_s390 += s390/irq_injection
 TEST_GEN_PROGS_riscv = $(TEST_GEN_PROGS_COMMON)
 TEST_GEN_PROGS_riscv += riscv/sbi_pmu_test
 TEST_GEN_PROGS_riscv += riscv/ebreak_test
+TEST_GEN_PROGS_riscv += riscv/readonly_memslot_test
 TEST_GEN_PROGS_riscv += access_tracking_perf_test
 TEST_GEN_PROGS_riscv += arch_timer
 TEST_GEN_PROGS_riscv += coalesced_io_test
diff --git a/tools/testing/selftests/kvm/riscv/readonly_memslot_test.c b/tools/testing/selftests/kvm/riscv/readonly_memslot_test.c
new file mode 100644
index 000000000000..0f73008b83f5
--- /dev/null
+++ b/tools/testing/selftests/kvm/riscv/readonly_memslot_test.c
@@ -0,0 +1,86 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include "kvm_util.h"
+#include "ucall_common.h"
+
+#define TEST_GPA	0xc0000000UL
+#define TEST_SLOT	10
+#define CODE_OFFSET	8
+#define INITIAL_VALUE	0x12345678U
+#define STORE_VALUE	0x87654321U
+#define CODE_RESULT	42
+
+static void guest_code(gva_t gva)
+{
+	u32 *data = (u32 *)gva;
+	int (*func)(void);
+
+	func = (void *)(gva + CODE_OFFSET);
+
+	GUEST_ASSERT_EQ(READ_ONCE(*data), INITIAL_VALUE);
+	asm volatile("fence.i" ::: "memory");
+	GUEST_ASSERT_EQ(func(), CODE_RESULT);
+
+	/*
+	 * The VS-stage mapping permits writes. KVM must exit to userspace
+	 * for this store because the G-stage memslot is read-only.
+	 */
+	WRITE_ONCE(*data, STORE_VALUE);
+
+	/* Userspace completes the MMIO without modifying the backing memory. */
+	GUEST_ASSERT_EQ(READ_ONCE(*data), INITIAL_VALUE);
+	GUEST_DONE();
+}
+
+int main(void)
+{
+	/* addi a0, zero, 42; jalr zero, 0(ra) */
+	const u32 insns[] = { 0x02a00513, 0x00008067 };
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct kvm_run *run;
+	struct ucall uc;
+	gva_t gva;
+	u32 *data, value;
+
+	TEST_REQUIRE(kvm_has_cap(KVM_CAP_READONLY_MEM));
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, TEST_GPA,
+				    TEST_SLOT, 1, KVM_MEM_READONLY);
+	gva = vm_unused_gva_gap(vm, vm->page_size, KVM_UTIL_MIN_VADDR);
+	virt_pg_map(vm, gva, TEST_GPA);
+	vcpu_args_set(vcpu, 1, gva);
+
+	/* Keep the host mapping writable to test the memslot protection. */
+	data = addr_gpa2hva(vm, TEST_GPA);
+	*data = INITIAL_VALUE;
+	memcpy((u8 *)data + CODE_OFFSET, insns, sizeof(insns));
+
+	run = vcpu->run;
+	vcpu_run(vcpu);
+	if (get_ucall(vcpu, &uc) == UCALL_ABORT)
+		REPORT_GUEST_ASSERT(uc);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_MMIO);
+	TEST_ASSERT_EQ(run->mmio.is_write, 1);
+	TEST_ASSERT_EQ(run->mmio.phys_addr, TEST_GPA);
+	TEST_ASSERT_EQ(run->mmio.len, sizeof(value));
+	memcpy(&value, run->mmio.data, sizeof(value));
+	TEST_ASSERT_EQ(value, STORE_VALUE);
+	TEST_ASSERT_EQ(*data, INITIAL_VALUE);
+
+	/* Complete the MMIO write and verify that the guest resumes. */
+	vcpu_run(vcpu);
+	switch (get_ucall(vcpu, &uc)) {
+	case UCALL_DONE:
+		break;
+	case UCALL_ABORT:
+		REPORT_GUEST_ASSERT(uc);
+		break;
+	default:
+		TEST_FAIL("Unexpected guest exit: %u", run->exit_reason);
+	}
+	TEST_ASSERT_EQ(*data, INITIAL_VALUE);
+
+	kvm_vm_free(vm);
+	return 0;
+}

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.34.1

