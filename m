Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796431151;
	b=d8cuSDIuyx2k+qMrTMHHdTxCynk223NTt6d3jYdqj13ZBcmqi//mpdGdcwf2FKVNEhhw
	 KSVGerN8r+zzM4Qt4/IxEtvnLlzqttRsI2+QVaMmwBhYNa7e39nZm7NLVjGdTV5r2Als0
	 IOyOkR4z82pnl56Q0fM+ZJQHXehQ0tcri9aXhA+UQ/pSaVpo/qPbN1/b/hkNO6aFU10fb
	 gMnRtJnw4Uz62mzCO/ANT9+UF6qDN4N/z/VOYYgKN9nmtWvCJXVsteZtXtgD1Gyj+Z7V0
	 2C4CDgpnAWLaBSjJI9ve2SAinlnxhAPOxdC0J6XYxT7bi8jv+blGPoyyo2YzxfLn2Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796431151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Zhsl8vSjHPGMpbHP/B+hBBnxaVAI4zg9NWzPStIV1bU=;
	b=SZyYZi0DRLT2ScBhVkotBWUSD7/4YcxyTWXjNyMGzaFxpm+a6poWNZ7IHA2oSCWeY67V
	 vIIZWK8U9L+u0xI+qIHBgaaWKQjlyr/UKsGflsjhicBdfZW/lAAGOVi0rLNzTIpQcda88
	 rCuHE9OCfUwdLjQP5N9UUThO7KC4F1636YXMBLs8ZhXs5lnWCQfeWYsPNzRxYMTu6DgI4
	 OB5MzuWdaiwvsCPelGRiKLwG8uOQIuei3k2swtJS93YQ3QyWjmUtuwzhT7ROYAEtQNMBl
	 szKggQT3HgK2NB5cy941PkFYu+gHOGIWLG6xRUpetPuU8zVv9JJlTA0rGMc0WbXDXsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fvWjXDfC;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC1A606A337
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 00:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDC1A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wyihan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fvWjXDfC
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce0e35f71c4so857599a12.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 16:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796431150; x=1797035950; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zhsl8vSjHPGMpbHP/B+hBBnxaVAI4zg9NWzPStIV1bU=;
        b=fvWjXDfCU6x+5zXupGF5eQ50zjX1d2rK6s8teFeqa3/97l0YkpM0RfMMJ5RPmttzGR
         8M28tUqOCjEJUbHW0G5GWvlOdfsUfuM57nJJ8PrEILtGYwq77cRGz1YnsHartnG7PpA/
         pLWiSH0i57prwiBodjKetwtmJQeiIMtiZAoa2eBZf6+7D3zYBTMk8R3Qk3BSKyd2ZA6P
         kDKcnIHTJj13lpFgPZ+IQM+xlUCBVVTRfTjmQqo7MVqEZhsCM3XZSGkxajQvM4KLLzYc
         zJz433RqaYIFqxELjmAyCVquRw2ruCNClAV4zLV89nbMZzKLTkL60Wt7vNtkOd2t49mC
         gAew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796431150; x=1797035950;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zhsl8vSjHPGMpbHP/B+hBBnxaVAI4zg9NWzPStIV1bU=;
        b=0XHpuQF0fHQine4sEql/Y6AMBXoW49sBaxM5WXM8Kk3PdYmOA8GYt2HLgD8oRa6tBX
         zJOQboypjZTuPIjLFHLUSe9ClkG17OK429v4MuoPc0+5+D16KBHGOOK6LUvDL+PBO75A
         OlotwbiS0kqiE2yb4vKIffI+6RXDfsWDmTVfNqclV7iig0vY8e/IrsaaVf1AZHv9L8XZ
         98id7ogN9T3ASMLIP1ZwloXo2iNoPZpK6GTKPpyDsPHn1TMcUVobruCgMm2Wn36bSD6X
         MeJfV1iroQnWDjtRE1YcnVYX/grVo9sC244SE/+mWpW22HpjXRh5RHlRHEHhdgbmg2I/
         JBIQ==
X-Forwarded-Encrypted: i=1; AL+hErFHDhSCHTS4O0oETgogABFxc83IMcNn8Psss4DYKkdKmO51a72ykRVbSetGlkenP98bLQwWwsmy75jTrYOmJwM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jJXxLDDrJSbSzgzDnpYSBA1fTi9YcbuqErBGQ2Bo+GlOBZ7ti
	Km0mrXL/B6UsYb/nTLYVopiCON9cLUMblHLEZCIHQkmj4xRxzaG4K9cqJSXdC3SKJEn1Q1asGcN
	w7Z6lSw==
X-Received: from pgcjt20-n1.prod.google.com ([2002:a05:6a02:8b14:10b0:ce1:280e:c5f9])
 (user=wyihan job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:431e:b0:3fa:988:1ba7
 with SMTP id adf61e73a8af0-4155f009db3mr3545358637.11.1796431149993; Fri, 04
 Dec 2026 16:39:09 -0800 (PST)
Date: Sat, 05 Dec 2026 00:36:36 +0000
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796431148; l=1718;
 i=wyihan@google.com; s=20260319; h=from:subject:message-id;
 bh=unZWjpNs55rAKnVLXCahmWf58s+CFaFQoSeOkV6hwIo=; b=dDxWIReLSg7wUB1uGfunSMR8DqGy5ICHelpuDSmbP+zPynPHL7TyFLAQ5VnuLKmhd+D5O/37B
 1jlLiBN5/Z6CH1jbMdONSSGGzlHf69JHrFu5RCCKugHGKXEmCiwv+eC
X-Mailer: b4 0.14.3
Message-ID: <20261205-tdx-selftests-ii-v1-1-dd9f6b6fe20c@google.com>
Subject: [PATCH RFC 1/9] KVM: selftests: TDX: Add TDX_TEST() macro to tdx_vm_test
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

Introduce a TDX_TEST() wrapper macro that creates a single-vCPU TDX VM
with the specified guest code and frees the VM upon test completion, and
convert verify_td_lifecycle to use it.

No functional change intended.

Signed-off-by: Lisa Wang <wyihan@google.com>
---
 tools/testing/selftests/kvm/x86/tdx_vm_test.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/tools/testing/selftests/kvm/x86/tdx_vm_test.c b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
index 7cdcaf33b585..6ab8ad52bd4e 100644
--- a/tools/testing/selftests/kvm/x86/tdx_vm_test.c
+++ b/tools/testing/selftests/kvm/x86/tdx_vm_test.c
@@ -6,24 +6,31 @@
 #include "ucall_common.h"
 #include "kselftest_harness.h"
 
+#define TDX_TEST(test, guest_code)						\
+static void __tdx_test_##test(struct kvm_vm *vm, struct kvm_vcpu *vcpu);	\
+										\
+TEST(test)									\
+{										\
+	struct kvm_vcpu *vcpu;							\
+	struct kvm_vm *vm;							\
+										\
+	vm = vm_create_shape_with_one_vcpu(VM_SHAPE_TDX, &vcpu, guest_code);	\
+	__tdx_test_##test(vm, vcpu);						\
+	kvm_vm_free(vm);							\
+}										\
+static void __tdx_test_##test(struct kvm_vm *vm, struct kvm_vcpu *vcpu)
+
 static void guest_code_lifecycle(void)
 {
 	GUEST_DONE();
 }
 
-TEST(verify_td_lifecycle)
+TDX_TEST(verify_td_lifecycle, guest_code_lifecycle)
 {
-	struct kvm_vcpu *vcpu;
-	struct kvm_vm *vm;
 	struct ucall uc;
 
-	vm = vm_create_shape_with_one_vcpu(VM_SHAPE_TDX, &vcpu,
-					   guest_code_lifecycle);
-
 	vcpu_run(vcpu);
 	TEST_ASSERT_EQ(get_ucall(vcpu, &uc), UCALL_DONE);
-
-	kvm_vm_free(vm);
 }
 
 int main(int argc, char **argv)

-- 
2.56.1.915.g69d5ec7298-goog

