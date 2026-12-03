Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796341798;
	b=lLsUbR4Am9jmXUP0lsg1GvGj3P+SdWykf9cvI+wsWgykXd9gxV8HWXElrBBXgrIyQaF4
	 rmXnWFvlUPoRfCTQv+R7FolobcJ0f2T7s8FubELJaNKYv7JQy691YDWCkgzE0fMwhKqw1
	 lTIrjEj1oVrp5fHda8yNSTb+eccZGS2AmmfKF9VoirbVqeIzRIk0n8wN8/knOf5fvyeLT
	 li75p4WaZYpjEotZfCDDdv6yOT2+Q7GhU4+ueOmjfZoUuU0g7pHWSmH6dsiopUnqeVI+K
	 2nqFD1RkI7ArBwVxaRG4GzrW7naS3QNZ2qsGS5dj3aHWHoQLFEhyEP3ZI93Y3vVMcIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341798;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=VbMwgSeYtYUMWTHzNNSsnWVugYi+ITwYfadXiDUSKs0=;
	b=lPpvhNpxDUCQILGvxsgxM4iy5uiNAyXmJC+i/m0xOOQfrNmWdxhDt8dfSrepig3pFMBF
	 9kN2h/Zb8Ms933dsexE0OlVn0e1cTLtERlHFCmCox8vsKF1I8p1za3eZN0HWhYvNO+qOn
	 wYNY46emQ/d1uS4LtT0jx20uLpjFm0eP/3DaMaCDjCFvlVeBmunuvigVnM0Ugkr3dTWu2
	 bdTZArSz9qYbVR0/M3/ZLZyD6YVyOvLvba+vJOvOOE3khhzCI9lANFAyArEfSi73NE96Y
	 zeYdkirQQP2PDjJqmQnQN4pRHcV7JueGO1V4pVV+y60SgtpfZ7iYvleTjSZo6R0kqGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=Q7z09JyG;
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCA2606A32D;
	Thu,  3 Dec 2026 23:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBCA2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=Q7z09JyG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796341791; x=1796600991;
	bh=VbMwgSeYtYUMWTHzNNSsnWVugYi+ITwYfadXiDUSKs0=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Q7z09JyGZtQXOJuts1D6frWB31obgSQarxv/OiV9CBZ7suGu1lgJXinVv6CoQVFnx
	 dMt++RRsUF/tIqNLUcPyHudaw/++/RrSGDc0F6+K0YOBfTC8k/dCvu52pSpwAtS3Yu
	 IiYsymHU6uOGZ5ZdIUby03/cYAzQwUjxhZmKpp2V4AcgZoxHl2I9OvGvf9vG2Fngm7
	 iNDVLPpJtSYeEEtA7l9zYpSewFmx0BRih9qRF522YqoHxR6uatrGmUeqB2744Ev+yG
	 8TRfn4DYwnWI7OpIpI2dXHNFcvRQrMF6l8TMD8wKF9M/kS2+PTBK+k2pTXvW84uvYf
	 DpoLriqnuZ80A==
X-Pm-Submission-Id: 4jgWZP2yFGz2ScNx
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Fri, 04 Dec 2026 00:49:20 +0100
Subject: [PATCH 07/10] KVM: selftests: Add helpers for nested EPT
 shadow-stack and MBEC tests
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-nested-sss-v1-7-57de06f58b2b@reusswig.codes>
References: <20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes>
In-Reply-To: <20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Jon Kohler <jon@nutanix.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Chao Gao <chao.gao@intel.com>, Maxim Levitsky <mlevitsk@redhat.com>, 
 Vitaly Kuznetsov <vkuznets@redhat.com>, 
 Panayotis Katsaloulis <panayotis@panayotis.com>, 
 =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4941; i=dennis@reusswig.codes;
 h=from:subject:message-id; bh=b4jMVSWLj1lkvjoKp+ybbrJcS4+AViY0HIDpKQi5+BQ=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrEgAPcw8iNvSBr99RtIic8/wH2HH8TGV7srlNV
 vXCunNBgdqJAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCaxIADwAKCRBgbnKEZUxr
 gl6yD/4/FaUq/fZ25h3Ekc3s3/M0Dyb+oVE10vSGa0/UkvyL0EMJKMv0XSGkUBjjMTSLqE0ypz0
 28pu5bQ8L5bwC21IjFpnATMI0RKw8WG0edIR9H7R4nrcb6iLoUOh+YqgOcIKrayTbouumg3cnvr
 rT+N1kBX3JBgYCn0GgbDkIheQjHfjbzgtbvg15XvQEElvotk1SqFjnpyQRzR7gvzmGVVu1fTaey
 q/DePm2EDpOAeHgTQ1a+ARnRvbHHhLTIbTXKl50G+a4HBT6tNdfGY3sda1TtZEDGcZXP5ftjkIr
 2RCkiPzu7+arVMJG9I6EW2rxprEtM9OYPB0kQtRM+OL8r8siggJSdkoouI98yrs/L8JYPzk1Se1
 6v8D/3ntjBlyt+A9VbcR4syYojWdsVHI4RD+Xb5Bj90q2aLi+TCK74ikuEmtqT2ZlEmGA6+YtVc
 FiOTpWRGsnyOpeJlfDJ8Mw1Oz4YW59cSVIZK3fl/QHpgf5jYMxXKKEinm4vgSSUIJBAdX67ODxr
 J5sKqfZ/omz8/D2u2ip+zofCcdr8mePOwLqAg6pOHTfhpVc/PBZL5e/D36+2deNkcKWAZ6hGdDl
 qpSJWAwcYfW59LeFkx0FACXKvOPbAEEnNtKrOQ+R7odcg1yct5Po2xE8ifmkg1QyYTtefQc+fPo
 Ne9W/UERdhwliSQ==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

Add __tdp_get_pte() to look up the EPT entry of an L2 GPA, and the VMX
definitions the following tests use: the CET VMCS fields and VM-entry
and VM-exit controls, mode-based execute control, the EPT capabilities
for advanced VM-exit information and supervisor shadow-stack control,
X86_CR4_CET and the EPT violation exit qualification bits for user
execute, shadow-stack access and supervisor shadow-stack page.

Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 tools/testing/selftests/kvm/include/x86/processor.h |  5 +++++
 tools/testing/selftests/kvm/include/x86/vmx.h       | 11 +++++++++++
 tools/testing/selftests/kvm/lib/x86/processor.c     |  9 ++++++---
 3 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/kvm/include/x86/processor.h b/tools/testing/selftests/kvm/include/x86/processor.h
index 3e4351ccb359..79f399a40333 100644
--- a/tools/testing/selftests/kvm/include/x86/processor.h
+++ b/tools/testing/selftests/kvm/include/x86/processor.h
@@ -93,6 +93,7 @@ const char *ex_str(int vector);
 #define X86_CR4_SMEP		(1ul << 20)
 #define X86_CR4_SMAP		(1ul << 21)
 #define X86_CR4_PKE		(1ul << 22)
+#define X86_CR4_CET		(1ul << 23)
 
 struct xstate_header {
 	u64				xstate_bv;
@@ -1641,6 +1642,7 @@ void tdp_map(struct kvm_vm *vm, gpa_t l2_gpa, gpa_t gpa, u64 size);
 void tdp_identity_map_default_memslots(struct kvm_vm *vm);
 void tdp_identity_map_1g(struct kvm_vm *vm,  u64 addr, u64 size);
 u64 *tdp_get_pte(struct kvm_vm *vm, u64 l2_gpa);
+u64 *__tdp_get_pte(struct kvm_vm *vm, u64 l2_gpa, int level);
 
 /*
  * Basic CPU control in CR0
@@ -1685,8 +1687,11 @@ u64 *tdp_get_pte(struct kvm_vm *vm, u64 l2_gpa);
 #define EPT_VIOLATION_PROT_READ		BIT(3)
 #define EPT_VIOLATION_PROT_WRITE	BIT(4)
 #define EPT_VIOLATION_PROT_EXEC		BIT(5)
+#define EPT_VIOLATION_PROT_USER_EXEC	BIT(6)
 #define EPT_VIOLATION_GVA_IS_VALID	BIT(7)
 #define EPT_VIOLATION_GVA_TRANSLATED	BIT(8)
+#define EPT_VIOLATION_SHADOW_STACK	BIT(13)
+#define EPT_VIOLATION_SSS_PAGE		BIT(14)
 
 bool sys_clocksource_is_based_on_tsc(void);
 
diff --git a/tools/testing/selftests/kvm/include/x86/vmx.h b/tools/testing/selftests/kvm/include/x86/vmx.h
index 8fd97434eee5..3cf3766f335c 100644
--- a/tools/testing/selftests/kvm/include/x86/vmx.h
+++ b/tools/testing/selftests/kvm/include/x86/vmx.h
@@ -61,6 +61,7 @@
 #define SECONDARY_EXEC_ENABLE_PML		0x00020000
 #define SECONDARY_EPT_VE			0x00040000
 #define SECONDARY_ENABLE_XSAV_RESTORE		0x00100000
+#define SECONDARY_EXEC_MODE_BASED_EPT_EXEC	0x00400000
 #define SECONDARY_EXEC_TSC_SCALING		0x02000000
 
 #define PIN_BASED_EXT_INTR_MASK			0x00000001
@@ -80,6 +81,7 @@
 #define VM_EXIT_SAVE_IA32_EFER			0x00100000
 #define VM_EXIT_LOAD_IA32_EFER			0x00200000
 #define VM_EXIT_SAVE_VMX_PREEMPTION_TIMER	0x00400000
+#define VM_EXIT_LOAD_CET_STATE			0x10000000
 
 #define VM_EXIT_ALWAYSON_WITHOUT_TRUE_MSR	0x00036dff
 
@@ -90,6 +92,7 @@
 #define VM_ENTRY_LOAD_IA32_PERF_GLOBAL_CTRL	0x00002000
 #define VM_ENTRY_LOAD_IA32_PAT			0x00004000
 #define VM_ENTRY_LOAD_IA32_EFER			0x00008000
+#define VM_ENTRY_LOAD_CET_STATE			0x00100000
 
 #define VM_ENTRY_ALWAYSON_WITHOUT_TRUE_MSR	0x000011ff
 
@@ -98,6 +101,8 @@
 
 #define VMX_EPT_VPID_CAP_1G_PAGES		0x00020000
 #define VMX_EPT_VPID_CAP_AD_BITS		0x00200000
+#define VMX_EPT_VPID_CAP_ADVANCED_VMEXIT_INFO	0x00400000
+#define VMX_EPT_VPID_CAP_SSS			0x00800000
 
 #define EXIT_REASON_FAILED_VMENTRY	0x80000000
 
@@ -270,6 +275,9 @@ enum vmcs_field {
 	GUEST_PENDING_DBG_EXCEPTIONS	= 0x00006822,
 	GUEST_SYSENTER_ESP		= 0x00006824,
 	GUEST_SYSENTER_EIP		= 0x00006826,
+	GUEST_S_CET = 0x00006828,
+	GUEST_SSP = 0x0000682a,
+	GUEST_INTR_SSP_TABLE = 0x0000682c,
 	HOST_CR0			= 0x00006c00,
 	HOST_CR3			= 0x00006c02,
 	HOST_CR4			= 0x00006c04,
@@ -282,6 +290,9 @@ enum vmcs_field {
 	HOST_IA32_SYSENTER_EIP		= 0x00006c12,
 	HOST_RSP			= 0x00006c14,
 	HOST_RIP			= 0x00006c16,
+	HOST_S_CET = 0x00006c18,
+	HOST_SSP = 0x00006c1a,
+	HOST_INTR_SSP_TABLE = 0x00006c1c,
 };
 
 struct vmx_msr_entry {
diff --git a/tools/testing/selftests/kvm/lib/x86/processor.c b/tools/testing/selftests/kvm/lib/x86/processor.c
index ee8a1715d844..fdf39dcea3c3 100644
--- a/tools/testing/selftests/kvm/lib/x86/processor.c
+++ b/tools/testing/selftests/kvm/lib/x86/processor.c
@@ -389,13 +389,16 @@ static u64 *__vm_get_page_table_entry(struct kvm_vm *vm,
 	return virt_get_pte(vm, mmu, pte, gva, PG_LEVEL_4K);
 }
 
-u64 *tdp_get_pte(struct kvm_vm *vm, u64 l2_gpa)
+u64 *__tdp_get_pte(struct kvm_vm *vm, u64 l2_gpa, int level)
 {
-	int level = PG_LEVEL_4K;
-
 	return __vm_get_page_table_entry(vm, &vm->stage2_mmu, l2_gpa, &level);
 }
 
+u64 *tdp_get_pte(struct kvm_vm *vm, u64 l2_gpa)
+{
+	return __tdp_get_pte(vm, l2_gpa, PG_LEVEL_4K);
+}
+
 u64 *vm_get_pte(struct kvm_vm *vm, gva_t gva)
 {
 	int level = PG_LEVEL_4K;

-- 
2.53.0

