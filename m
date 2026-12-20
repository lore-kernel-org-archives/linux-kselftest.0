Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786763;
	b=ioROYTA5fmbn55nrPD7e+vewbiOUA1hB55s1+HIp3mWkRPMYCfqD4RBuQU3fGp2gUyCR
	 +2uh/JCusb58XqPiiWhmy9Aw805ZbCCfOr3LHoZc4gMt0tyrWiyzuL2/wC3CEDPgrS1r1
	 y2KvLIF/RjMBYpQXN7NP+hIZfl8+UTNYQP60TDKxcqgCRu8KObI1EMgK0MDRkxkEGq3wZ
	 fRgbN+4Lp8iOeuzEYTwEz8zynvGA9/bW9bCY6FqiG17H+2NnoZxOaQfFOELJLv+DVjJQX
	 n7SjDh1G6wyudRg1YpmTQcan0d2SuQH55RJeRNrYQoMXQYLl0eFTpYYhmLN9jJcviGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tC0kU+dCght37i017t26gXvwySEIR7dsUhIT+S4xRHc=;
	b=ep9Rqzc4Hdnmcc6R1igBH/0QY9cnll+x00vGc6yjhODc7sPEwF/deU4WclM/niBrIuIi
	 d1zU2on1jTbHsnorVZjw2Ef9UsrMOAfXyLIvLQLIrtEKKlNweymYPfXherB1tv8CtP4K9
	 mGjPHjKt8zPGBddJrxq37+itGsZXKNR/LPiUazdXta/wGXP0q8lyFH9w9vpkNjMHIEJ45
	 pgrsJGKb4ceczBnkfDuuafdRzGpfVKs0VuI60+7FNOUR11VCb+TSXzPOjVwExySBLF4Ce
	 s8Iohn6ba+khU656cNONSXm5UCH/0aU8JBSE5KnowABmvSKhDhNHUOtaYuIMpsSTFXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RvTKIOVm;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66D6606A6A1
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 17:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E66D6606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RvTKIOVm
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-53664b4860bso37664611cf.1
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 09:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797786762; x=1798391562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tC0kU+dCght37i017t26gXvwySEIR7dsUhIT+S4xRHc=;
        b=RvTKIOVmxjXXjeOoDnDtR2L/r8V+NDnoTplvajcGmebZ7hmXgquujg4Iw3w7o2gout
         Ug5xArSBNdgC+4FFIBYsQJ8hhexEjK60095cRCMiX2ZnBbtLWmJnNL4PZVqLW9nFdn9I
         NxXcAay75PC2466YSQSUaFXbw961QkS7Du397XU6sGdjea7jFAikZQs0HSJj3+y2IkBX
         V5B42MUYnZZZ95ZSLG7JJGwKPktoqJalFYS1xA/ahommY7hlq/UFiu47xYzyfiDsm99m
         TpufNZvww4udy/3dgyQq2YNKk+w4L0kjxJeFRolUr7fHCFSNQelcbUzJL+KRnMdsvVen
         YiKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797786762; x=1798391562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tC0kU+dCght37i017t26gXvwySEIR7dsUhIT+S4xRHc=;
        b=O+e6XkIURreXYHSmy1vV8QPtxpFhpxcWvqeap0Tl/J8XLIFYrwUdfr9cxLyv8y4H1a
         DIsQqA+HCSNkEU0pVP6oltTUG5HgKtnY1zEY9vzchAbG6rQTcjnjp3+RBTKjwRXc7xnb
         ouhrk3HGFA6jPOmzy9k2SV5A4vMYn3UNMlWTj2RVBNmo7qGNeeqDubVIEY+uo9J5W3/b
         STqGl2V7C3uYX1tBbm3IdZb74TzpQ+IFQQ9zRPO2nIsqciGHjTXGzbRTorjowmqNYBXv
         tAg2hXyRdO8ICouIaH/ZuCv9uWZxmC81DFXu6i4Uq/oze+ZnLeANuJK7p/I7nBV3ik1N
         7VdQ==
X-Forwarded-Encrypted: i=1; AL+hErFfoMN0zJ3iYaWZd/7hYz3ji2+dDbzTjyvDO5mq3WHAuKAXQiQUeVdRW6UVIkDJAGg6IFHshmdMoLZl2R0HeBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4J51TtRRsZ6cbwTNtMX30lXBYHxHLhFr+4o3Ac3g9InbHi34Q
	84oUD2GZ+3EZfG0ABCRvHLkOYNz08r7fOdcCWPILdISZARjvD7ivmhIi
X-Gm-Gg: AZFdTZctjNJ0RKQu9vNhBeNJKEL918X0H6AkfMiRpaeidl/nj2YENKvi3ROflUDf+1R
	cV3GDC9iPLjtavvGVHnpSiAD8kb3qqWKdMYe3Ase1btW16lTdSgMwUnoC/xMTWagv9MiYoDrExy
	5WD1nCTq7MwmdHDSU86wvqDXwgXC11RYh0eHp0clO0ELxPWV2cnENU1ibQNVq2g/qyY039FdABD
	JqgMEWPrioWpl/zrY/s9TvppwobAaYW6lzPpMfrPk27NWb+lOQdziA2lt+mzeQzraczkS/W4KZy
	/Ax5GesaIHtmi3HYw8m6076mL9151hGxBEV2jvGfdL21PsEtwtF/Zil9ByMoka35AZWH/LzEB+y
	/m15iIjT4mbwNzPTKd7Tu2vXEef+ZWGfHephDXqbelQZdwy6ZKJ+1klIDCGvYhIIOT9K58Oo1lN
	rlfuTC1HUIXEhunUDj+R0oxkcYL8PS9O710LKZZ+HRXqLUTWo+aJxUvocNYCiI/9lA90fQ9lt9z
	JCWMSbX4dnTLE0QB0SOJoOe/UuBFLtuD7lhOxR+SFyYe8MiQkVldjFE00c5OcKnt97kbeE8gOGd
	dYj/2zmX4yT5QZRR7b6VYiXFVgqldpS6ReuBDQAr8bhWIXhbzj2TJtkkh3jnKiO1HGwRPZL2IW6
	ywnsStK1NZ7uixJjVkPEG/YQVFg==
X-Received: by 2002:a05:622a:606:b0:55f:cf8d:7d46 with SMTP id d75a77b69052e-5606a6fc2a6mr73706091cf.37.1797786761929;
        Sun, 20 Dec 2026 09:12:41 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248262c88dsm19564236d6.1.2026.12.20.09.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:12:41 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	weibeu <deepakrajko14@gmail.com>,
	regressions@lists.linux.dev
Subject: [PATCH v2 4/4] KVM: selftests: Test EPT misconfig/NPF during event vectoring
Date: Sun, 20 Dec 2026 20:12:29 +0300
Message-ID: <20261220171229.35156-5-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220171229.35156-1-ndokutovich@gmail.com>
References: <20261220144818.1169-1-ndokutovich@gmail.com>
 <20261220171229.35156-1-ndokutovich@gmail.com>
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

Add a selftest that maps the guest IDT in an MMIO page, triggers a
single one-byte MMIO exit to install an MMIO SPTE, then executes UD2 so
the #UD delivery reads the IDT from MMIO and triggers EPT misconfig (VMX)
or NPF (SVM) with valid IDT-vectoring information.  The existing
test_mmio_during_vectoring() test covers an unprimed MMIO IDT access;
this test primes the MMIO SPTE first.

Require TDP and MMIO caching, validate the hardware exit reason and, on
VMX, the IDT-vectoring word, and assert that KVM exits with
KVM_INTERNAL_ERROR_DELIVERY_EV and the IDT gate GPA in data[3] instead of
looping in KVM_RUN.  On SVM, verify that EXITINFO1 has PFERR_RSVD_MASK
set.  Reuse shared descriptor and exit helpers, check ndata >= 4, and
report results through the kselftest TAP wrappers.  The timeout uses
immediate_exit with SIGALRM blocked around userspace phases so no pending
signal can time out the next run.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../kvm/x86/ept_misconfig_vectoring_test.c    | 169 ++++++++++++++++++
 2 files changed, 170 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 283c59d7649c..59f8c571fd22 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -81,6 +81,7 @@ TEST_GEN_PROGS_x86 += x86/dirty_log_page_splitting_test
 TEST_GEN_PROGS_x86 += x86/feature_msrs_test
 TEST_GEN_PROGS_x86 += x86/evmcs_smm_controls_test
 TEST_GEN_PROGS_x86 += x86/exit_on_emulation_failure_test
+TEST_GEN_PROGS_x86 += x86/ept_misconfig_vectoring_test
 TEST_GEN_PROGS_x86 += x86/fastops_test
 TEST_GEN_PROGS_x86 += x86/fix_hypercall_test
 TEST_GEN_PROGS_x86 += x86/hwcr_msr_test
diff --git a/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c b/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c
new file mode 100644
index 000000000000..9c20b84791e6
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/ept_misconfig_vectoring_test.c
@@ -0,0 +1,169 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test that an EPT misconfig/NPF raised while the guest is delivering an
+ * event (here, #UD from UD2 with the IDT in an MMIO page) exits to userspace
+ * with KVM_INTERNAL_ERROR_DELIVERY_EV instead of looping in KVM_RUN.
+ */
+#include <errno.h>
+#include <signal.h>
+#include <string.h>
+#include <unistd.h>
+
+#include "kvm_util.h"
+#include "processor.h"
+#include "svm_util.h"
+#include "test_util.h"
+#include "vmx.h"
+#include "kselftest.h"
+
+#define MMIO_GPA	0x700000000ULL
+#define MMIO_GVA	MMIO_GPA
+#define IDT_LIMIT	(256 * sizeof(struct idt_entry) - 1)
+#define TIMEOUT_SECS	5
+#define TIMEOUT_MSG	"KVM_RUN timed out during %s (EPT misconfig/NPF vectoring loop)\n"
+
+/* VMX VM-EXIT INTR INFO / IDT-vectoring info fields (private asm/vmx.h). */
+#define VMX_VECTORING_VALID		(1ULL << 31)
+#define VMX_VECTORING_VECTOR_MASK	0xff
+#define VMX_VECTORING_TYPE_MASK		0x700
+#define VMX_INTR_TYPE_HARD_EXCEPTION	(3ULL << 8)
+
+static volatile sig_atomic_t timed_out;
+static struct kvm_run *run;
+static bool is_vmx;
+
+static void alarm_handler(int sig)
+{
+	timed_out = 1;
+	run->immediate_exit = 1;
+}
+
+static void guest_code(void)
+{
+	const struct desc_ptr idt_desc = {
+		.address = MMIO_GVA,
+		.size = IDT_LIMIT,
+	};
+	u8 dummy;
+
+	/* Trigger a single one-byte MMIO exit so KVM installs an MMIO SPTE. */
+	asm volatile("movb (%1), %0" : "=q"(dummy) : "r"((u64)MMIO_GVA)
+		     : "memory");
+	(void)dummy;
+
+	set_idt(&idt_desc);
+	asm volatile("ud2");
+}
+
+static int vcpu_run_with_timeout(struct kvm_vcpu *vcpu, sigset_t *alarm_set)
+{
+	int rc, saved_errno;
+
+	timed_out = 0;
+	vcpu->run->immediate_exit = 0;
+	alarm(TIMEOUT_SECS);
+	sigprocmask(SIG_UNBLOCK, alarm_set, NULL);
+	rc = __vcpu_run(vcpu);
+	saved_errno = errno;
+	alarm(0);
+	sigprocmask(SIG_BLOCK, alarm_set, NULL);
+	errno = saved_errno;
+
+	if (rc == -1 && errno == EINTR && timed_out)
+		return -ETIMEDOUT;
+	return rc;
+}
+
+static void check_delivery_ev(struct kvm_vcpu *vcpu, gpa_t expected_gpa)
+{
+	struct kvm_run *run = vcpu->run;
+	u32 ndata;
+
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_INTERNAL_ERROR);
+	ndata = run->internal.ndata;
+	TEST_ASSERT(ndata >= 4, "unexpected ndata %u", ndata);
+	TEST_ASSERT_EQ(run->internal.suberror, KVM_INTERNAL_ERROR_DELIVERY_EV);
+	TEST_ASSERT_EQ(run->internal.data[3], expected_gpa);
+	if (is_vmx) {
+		TEST_ASSERT_EQ(run->internal.data[1] & 0xffff,
+			       EXIT_REASON_EPT_MISCONFIG);
+		TEST_ASSERT(run->internal.data[0] & VMX_VECTORING_VALID,
+			    "missing VMX vectoring info: 0x%llx",
+			    run->internal.data[0]);
+		TEST_ASSERT_EQ(run->internal.data[0] & VMX_VECTORING_VECTOR_MASK,
+			       UD_VECTOR);
+		TEST_ASSERT_EQ(run->internal.data[0] & VMX_VECTORING_TYPE_MASK,
+			       VMX_INTR_TYPE_HARD_EXCEPTION);
+	} else {
+		TEST_ASSERT_EQ(run->internal.data[1], SVM_EXIT_NPF);
+		TEST_ASSERT(run->internal.data[2] & PFERR_RSVD_MASK,
+			    "NPF error code 0x%llx lacks RSVD",
+			    (unsigned long long)run->internal.data[2]);
+		TEST_ASSERT_EQ(run->internal.data[0], expected_gpa);
+	}
+	ksft_print_msg("KVM_EXIT_INTERNAL_ERROR suberror=%u ndata=%u data[1]=0x%llx data[3]=0x%llx\n",
+		       run->internal.suberror, ndata,
+		       (unsigned long long)run->internal.data[1],
+		       (unsigned long long)run->internal.data[3]);
+}
+
+int main(void)
+{
+	struct kvm_vcpu *vcpu;
+	struct kvm_vm *vm;
+	struct sigaction sa = {};
+	sigset_t alarm_set;
+	gpa_t expected_gpa = MMIO_GPA + UD_VECTOR * sizeof(struct idt_entry);
+	unsigned int nr_mmio = 0;
+	const char *phase;
+	int rc;
+
+	TEST_REQUIRE(host_cpu_is_intel_compatible || host_cpu_is_amd_compatible);
+	TEST_REQUIRE(kvm_is_tdp_enabled());
+	TEST_REQUIRE(get_kvm_param_bool("mmio_caching"));
+	is_vmx = host_cpu_is_intel_compatible;
+
+	sigemptyset(&alarm_set);
+	sigaddset(&alarm_set, SIGALRM);
+	sigprocmask(SIG_BLOCK, &alarm_set, NULL);
+	sa.sa_handler = alarm_handler;
+	sigemptyset(&sa.sa_mask);
+	TEST_ASSERT(!sigaction(SIGALRM, &sa, NULL), "sigaction failed");
+
+	ksft_print_header();
+	ksft_set_plan(1);
+
+	vm = vm_create_with_one_vcpu(&vcpu, guest_code);
+	virt_map(vm, MMIO_GVA, MMIO_GPA, 1);
+	run = vcpu->run;
+
+	phase = "MMIO priming run";
+	for (;;) {
+		rc = vcpu_run_with_timeout(vcpu, &alarm_set);
+		if (rc == -ETIMEDOUT) {
+			ksft_test_result_fail(TIMEOUT_MSG, phase);
+			kvm_vm_free(vm);
+			ksft_finished();
+		}
+		if (rc == -1 && errno == EINTR)
+			continue;
+		TEST_ASSERT(!rc, "KVM_RUN failed rc=%d errno=%d", rc, errno);
+
+		if (run->exit_reason == KVM_EXIT_MMIO) {
+			TEST_ASSERT_EQ(nr_mmio, 0);
+			TEST_ASSERT(!run->mmio.is_write, "expected MMIO read");
+			TEST_ASSERT_EQ(run->mmio.len, 1);
+			TEST_ASSERT_EQ(run->mmio.phys_addr, MMIO_GPA);
+			run->mmio.data[0] = 0;
+			nr_mmio++;
+			phase = "EPT misconfig/NPF run";
+			continue;
+		}
+
+		TEST_ASSERT_EQ(nr_mmio, 1);
+		check_delivery_ev(vcpu, expected_gpa);
+		ksft_test_result_pass("EPT_MISCONFIG_VECTORING_RESULT=PASS\n");
+		kvm_vm_free(vm);
+		ksft_finished();
+	}
+}
-- 
2.43.0

