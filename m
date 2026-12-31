Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798750646;
	b=slP/vFBLIAerkimb8PXLEZGTt2JeZfvIZx+RTFf6a79Glw+Q0Zlu+3COx+KPtFuLRtbl
	 JDe6hItIBaf05x2R4EUXqS/3JO/pNnsm0z8ALah2E32fuYO8+hZG7i29kPdwiOxhuM8gA
	 9errlGGQx+dYXd8g7HsCMKUwG2Xv1f4QzX7uRgKOWqXAIEzy7S5Bs4YFVopVbIFIzvS3x
	 JHHzYaPKtK5XfydiUGA4vjSm9oPM0JIusGQP2ef1TSVPnL2GvgiE4R/WZhfE7q54CUXi6
	 m/Myeb3UbErURObPL/YfrUA9oJhmRzeMi+RhhEIIvv/1gT59Ta0O8i97pO2CbRs4qKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qokEvV7ARPxX91iQ8/mPMLkdDM0MtnBi0RIguZ70Dug=;
	b=4uk5THazFrgjrKprnvRoM3Tuaa12J0dQFFEJZuaNK+xwzJg5AEVYUcCjRE6gzyUn76FX
	 Xzl9+8V1GDxQApvbkRpTVVmI3MECy2j/5ReaUi7hca73u0Ahh+gx1cLe77qlIM76Bq+Kl
	 4ytTdkrmZ0jI8ncS3fneNi3Z8TtFLMbBJ1VI5AIQoJxbS5uuB4jjAc9oIjR4U+lI2dChz
	 8TL3hlIqjPDLphVR2CFPgCypKbLa6KV7Of005ZvnmyL8ovR7zY0qUkev3PQdGcc9VtKOL
	 QKd7Pi446sRBv1jfIDjsV3PnK2LgFyKY7JCmpIMvv0xmAdYE/2c3nEIte78XeVY9WSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmNr+aAR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8555606A683
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 20:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8555606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmNr+aAR
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-68226988f6cso5579399d50.2
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 12:57:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798750645; cv=none;
        d=google.com; s=arc-20260327;
        b=SqjIzrngzsPcZurDn0HcXtUNBmAPHbZCbk9cTc9DefDbvv72TOCEbj5gh70q+khJeC
         ruF5jdJ2PFW9o2m/Y4lgNQcnqpBXSHcdqYWLF5SUrfyEHAXtchovqyz4WIrmZGzxu2dO
         IrbmoydTu1+H9P9Y0pFuNkFrTaz3ZXoGAyD5SWPZQvplSHsPYHkaByMqBeTpFq/aeqoO
         Q+n8/uoio6McKn65p/KiI4leCY+y5IsicbfR+CxkkNRNOCfwLd3WhRFj0u4PthesfZEc
         aRlOO7SV+rJ0OMVhGS+5UavovBBmznHJA9lZ6RjXX1hGEfsX1uX96ny/mU8tcbcQFtLj
         GTQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=qokEvV7ARPxX91iQ8/mPMLkdDM0MtnBi0RIguZ70Dug=;
        fh=UQPfbJwe5qybWk9ZPzcWq+j/4XpuuWY1WlODRpL1oRk=;
        b=sM7opAhnc38r9QKBpxh4JpKFxwt0naii8bSM2EU0dXEbRHby+anDVJ/nttrUXtF0Yt
         LBZFjjBlFbwc2XBnAzHzznEdU/RMt7MuZqw3wtlWxdO3+muKOfRekllTPdGO2DxhfKPb
         704jM2h2AHYdooRv0//j8YdjbEmYEtGNLVV4wG6tIaP5si48wtWGaaLUwQSsBPtzvzEC
         GqzXzTCN7Hny/CWciRKwQj6cihxCRpAQIinUOGT49IdK/tstU3hzZbbZertomqVM5WEE
         yljB2gXmHzxcjhA8Wc6d/oOvHNMEiHGvAzqiOS0xMoNuNUQDE5IUEUn8zquEadCkrz9A
         SOjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750645; x=1799355445; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qokEvV7ARPxX91iQ8/mPMLkdDM0MtnBi0RIguZ70Dug=;
        b=PmNr+aARSUh4unrVI5RQFEwqYYV3tNB65NbZVjoKz0QWJdEX7JZ33qQPDnPg8m/PQm
         kLkhq4NEJ5sX59kuJfkk4yQC/yvOKIApPXILq5hhGmuhycY7fE9jUkdR4OJ1aG2iNQm5
         2dqJFTK9yyj6TJ77PXwu/9KXd5mBnzR1HO1K0NiRMaD8fMXgHlOtUO0fzMYf6IA4HWD7
         FmANpdKaXC/stGP1uSp+51h+pTfON8yZwxftJPAHDKBMR5Qd1gaPNt3oVGPxTomBO0la
         tj4uQFApEtrrKTsXK42LBbwAG5uLZyeLlXc6Q/iwvJGnRHPZ3J8ppaNJ67aaCZ79yeuu
         7Wpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750645; x=1799355445;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qokEvV7ARPxX91iQ8/mPMLkdDM0MtnBi0RIguZ70Dug=;
        b=bm+f2OGCI3DqjaYA+PANmg9mbPbe8sqTI3mPfk7F0auRNiyhf406r3L5pGX+C0nZeb
         UXzfFbu+ytUWig0V/jRbEpLs3PZ+3o7Z7VmY7Fxhe6vnaYOxT00uxCXdhCMwxrnZL9hl
         ZUQ9eeT+eLn4JZll8kATzJ4W8W+56yoY8hGVMCiEYNY8XEI6tbr+qEWH82B85V7sYuFu
         Ux+3bcajRMbv4bPcI3V3U3xeyZ3XmGrfJx2oFdJnl7UEOATyhq/ulprPMV2C2hIhoFOR
         201KbD4PPdewBgvrDKRuAf2sHzg+a2QGBI6PiiFetmeOuvshO08EXL0ra50zMG2n9ziX
         BOBw==
X-Forwarded-Encrypted: i=1; AL+hErEDx0U8BL1swJasileLPAbmdEhwTRD4XDWi9zBp0HOsw0Qt2+3+YoZ9JPUd94nM9omb4SlLk8wWvezDcUW7r1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4W7br32WZ5NEEx4LtciIjRcKJ180881bB7fp09cs9Krbk+4YE
	TvVy+pOL5ib2pny8Hrm/9eYfV2Ml7FTK5neCeugQsg+ls2CuWz+CF0LN1LoVsj7jcdOziNrLqGQ
	6lTfKlYC86EtgZtca1JUC5b8M/mNegA4=
X-Gm-Gg: AZFdTZcVaDXpU7WjwVk7dUF7iqIZqaqZ1agR5qvQwGrrJJFBi9R5n/GUAWglAmzFPvz
	2kGQmj/32JElYqrbbdotZznwib19z9E1pBGcCuDFYs2LjNygS1+GWHRYD+Olggc5/4HRU14i4BY
	+DLKWnbST2fvtOQD+EtI5JaJrr6MOsXnbw4OnnRHHIp0Vi5sYRlNYM5G4IZbO0CXTGn9qIJmpg5
	8Ba17Ro264v3MQky0O86vaK+rjLuXsym+eL2uWp7UYMWzKKa1boPcdRtl4ekUfCNDe/5xXFQXei
	GP/BTYZXjACZ4E4v06nHAqI1+1qAIqzWhSpp7rYHDAHuNJZ4IQQzef2kd6G2I9AS3DTq5DGPAiz
	78usEdcbsDNxo0zeb4cKQgDQ/vctWHzjYq6JBOwklJRKYmgY9b8oxMswmbmw/csJUngB6kJXqsY
	NrifZAPIIeE3JYXuPkWe/EJeTktaULpWH3yAlaEFK9Na+woMhwdP9MuW+lOoFLLp8k+dq9/vdpo
	NfVtGQ6DrIJCXstBGZH2jlgk7A9bHNtsWU=
X-Received: by 2002:a05:690e:80f:20b0:67c:1268:ca92 with SMTP id
 956f58d0204a3-6820e9a15cbmr4551918d50.2.1798750644825; Thu, 31 Dec 2026
 12:57:24 -0800 (PST)
Received: from 797543243927 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 14:57:23 -0600
From: EJ Campbell <ej.campbell@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CABXAF11EZz-DpuSU1Va5ZcSMVAWO+VT1MkeQsabvPV+5qEnWkg@mail.gmail.com>
References: <CABXAF11EZz-DpuSU1Va5ZcSMVAWO+VT1MkeQsabvPV+5qEnWkg@mail.gmail.com>
Date: Thu, 31 Dec 2026 14:57:23 -0600
X-Gm-Features: Aa3M54qTThKmy22g09pKodj_DcArFVHJLx5wm_GMMxpJTs4--cgZbc_pBUYrwVc
Message-ID: <CABXAF11ewUhLkPQtzJ4WQGH99ZJSPANvju0NX6q9FQ4cKnEAiw@mail.gmail.com>
Subject: [PATCH 2/2] KVM: selftests: Test that a PV kick survives an async page-ready
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, x86@kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Jim Mattson <jmattson@google.com>, Shuah Khan <shuah@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Kick a vCPU while a page it touched is missing in the host, and then
provide the page. The vCPU then executes HLT with interrupts disabled,
and the kick must keep that HLT from blocking.

The bug only shows if KVM handles the completion before the vCPU executes
HLT, so the test tries 100 pages to hit that order.

Without the previous patch, the vCPU stays halted at the first or second
page in each of ten runs on an Intel Xeon Platinum 8259CL. With it, all ten
runs pass.

Signed-off-by: EJ Campbell <ej.campbell@gmail.com>
---
Claude wrote this test. I reviewed all of it.

 tools/testing/selftests/kvm/Makefile.kvm      |   1 +
 .../selftests/kvm/x86/pv_kick_async_pf_test.c | 165 ++++++++++++++++++
 2 files changed, 166 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/x86/pv_kick_async_pf_test.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm
b/tools/testing/selftests/kvm/Makefile.kvm
index 68da5c6cdc43..29bc4f935520 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -121,6 +121,7 @@ TEST_GEN_PROGS_x86 += x86/pmu_counters_test
 TEST_GEN_PROGS_x86 += x86/pmu_event_filter_test
 TEST_GEN_PROGS_x86 += x86/private_mem_conversions_test
 TEST_GEN_PROGS_x86 += x86/private_mem_kvm_exits_test
+TEST_GEN_PROGS_x86 += x86/pv_kick_async_pf_test
 TEST_GEN_PROGS_x86 += x86/save_restore_pf_stress_test
 TEST_GEN_PROGS_x86 += x86/set_boot_cpu_id
 TEST_GEN_PROGS_x86 += x86/set_sregs_test
diff --git a/tools/testing/selftests/kvm/x86/pv_kick_async_pf_test.c
b/tools/testing/selftests/kvm/x86/pv_kick_async_pf_test.c
new file mode 100644
index 000000000000..8755e643babf
--- /dev/null
+++ b/tools/testing/selftests/kvm/x86/pv_kick_async_pf_test.c
@@ -0,0 +1,165 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Completing an async page fault must not clear a pending PV kick.
+ *
+ * The waiter touches a page that is missing in the host, and the kicker kicks
+ * it before the page arrives.  The waiter then halts with interrupts disabled,
+ * and the kick must keep that HLT from blocking.
+ *
+ * The waiter can also reach HLT before KVM handles the completion.  That HLT
+ * consumes the kick and nothing is lost, so try with many pages.
+ */
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/kvm_para.h>
+#include <linux/userfaultfd.h>
+#include <pthread.h>
+#include <semaphore.h>
+#include <sys/ioctl.h>
+#include <sys/syscall.h>
+#include <time.h>
+#include <unistd.h>
+
+#include "kvm_syscalls.h"
+#include "kvm_util.h"
+#include "processor.h"
+#include "test_util.h"
+#include "ucall_common.h"
+#include "userfaultfd_util.h"
+
+#define MISSING_GPA		0xc0000000ul
+#define MISSING_SLOT		1
+#define NR_PAGES		100
+#define TIMEOUT_SEC		30
+
+static sem_t fault_pending, kicked, waiter_done;
+
+static void guest_waiter(void)
+{
+	int i;
+
+	for (i = 0; i < NR_PAGES; i++) {
+		/* KVM only does async page faults if interrupts are enabled. */
+		sti_nop();
+		READ_ONCE(*(u64 *)(MISSING_GPA + i * PAGE_SIZE));
+		cli();
+		asm volatile("hlt");
+	}
+	GUEST_DONE();
+}
+
+static void guest_kicker(u64 apic_id)
+{
+	for (;;) {
+		GUEST_ASSERT_EQ(kvm_hypercall(KVM_HC_KICK_CPU, 0, apic_id, 0, 0), 0);
+		GUEST_SYNC(0);
+	}
+}
+
+static int provide_page_after_kick(int uffd_mode, int uffd, struct
uffd_msg *msg)
+{
+	static char page[PAGE_SIZE] __aligned(PAGE_SIZE);
+	struct uffdio_copy copy = {
+		.dst = msg->arg.pagefault.address,
+		.src = (unsigned long)page,
+		.len = PAGE_SIZE,
+	};
+
+	sem_post(&fault_pending);
+	while (sem_wait(&kicked))
+		TEST_ASSERT(errno == EINTR, "sem_wait() failed, errno = %d", errno);
+	TEST_ASSERT(!ioctl(uffd, UFFDIO_COPY, &copy), "UFFDIO_COPY failed,
errno = %d", errno);
+	return 0;
+}
+
+static void run_to_ucall(struct kvm_vcpu *vcpu, u64 expected)
+{
+	struct ucall uc;
+	u64 cmd;
+
+	vcpu_run(vcpu);
+	TEST_ASSERT_KVM_EXIT_REASON(vcpu, KVM_EXIT_IO);
+	cmd = get_ucall(vcpu, &uc);
+	if (cmd == UCALL_ABORT)
+		REPORT_GUEST_ASSERT(uc);
+	TEST_ASSERT_EQ(cmd, expected);
+}
+
+static void *waiter_thread(void *vcpu)
+{
+	run_to_ucall(vcpu, UCALL_DONE);
+	sem_post(&waiter_done);
+	return NULL;
+}
+
+/* Wait for something that the waiter only does if its last HLT returned. */
+static void wait_for_waiter(sem_t *sem, int nr_halts)
+{
+	struct timespec deadline;
+	int r;
+
+	clock_gettime(CLOCK_REALTIME, &deadline);
+	deadline.tv_sec += TIMEOUT_SEC;
+	do {
+		r = sem_timedwait(sem, &deadline);
+	} while (r && errno == EINTR);
+
+	TEST_ASSERT(!r || errno == ETIMEDOUT, "sem_timedwait() failed, errno
= %d", errno);
+	TEST_ASSERT(!r || nr_halts, "No fault on the first page after %d s",
TIMEOUT_SEC);
+	TEST_ASSERT(!r, "No progress after kick %d for %d s",
+		    nr_halts, TIMEOUT_SEC);
+}
+
+/* KVM resolves async page faults in a worker, so user mode only
isn't enough. */
+static void require_uffd_for_kernel_faults(void)
+{
+	int uffd = syscall(__NR_userfaultfd, O_CLOEXEC | O_NONBLOCK);
+
+	__TEST_REQUIRE(uffd >= 0 || (errno != EPERM && errno != ENOSYS),
+		       "userfaultfd isn't available for kernel faults, errno = %d", errno);
+	if (uffd >= 0)
+		close(uffd);
+}
+
+int main(void)
+{
+	struct kvm_vcpu *vcpus[2], *waiter, *kicker;
+	struct uffd_desc *uffd;
+	pthread_t thread;
+	struct kvm_vm *vm;
+	int i;
+
+	TEST_REQUIRE(kvm_cpu_has(X86_FEATURE_KVM_PV_UNHALT));
+	require_uffd_for_kernel_faults();
+
+	vm = vm_create_with_vcpus(2, guest_waiter, vcpus);
+	waiter = vcpus[0];
+	kicker = vcpus[1];
+	vcpu_arch_set_entry_point(kicker, guest_kicker);
+	vcpu_args_set(kicker, 1, (u64)waiter->id);
+
+	vm_userspace_mem_region_add(vm, VM_MEM_SRC_ANONYMOUS, MISSING_GPA,
+				    MISSING_SLOT, NR_PAGES, 0);
+	virt_map(vm, MISSING_GPA, MISSING_GPA, NR_PAGES);
+
+	sem_init(&fault_pending, 0, 0);
+	sem_init(&kicked, 0, 0);
+	sem_init(&waiter_done, 0, 0);
+	uffd = uffd_setup_demand_paging(UFFDIO_REGISTER_MODE_MISSING, 0,
+					addr_gpa2hva(vm, MISSING_GPA),
+					NR_PAGES * PAGE_SIZE, 1,
+					provide_page_after_kick);
+
+	kvm_pthread_create(&thread, NULL, waiter_thread, waiter);
+	for (i = 0; i < NR_PAGES; i++) {
+		wait_for_waiter(&fault_pending, i);
+		run_to_ucall(kicker, UCALL_SYNC);
+		sem_post(&kicked);
+	}
+	wait_for_waiter(&waiter_done, NR_PAGES);
+
+	kvm_pthread_join(thread, NULL);
+	uffd_stop_demand_paging(uffd);
+	kvm_vm_free(vm);
+	return 0;
+}
-- 
2.43.0
