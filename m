Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891741;
	b=Ym0281XDDOgsmUdEMcqxvUK9iPkkgsMq0DXHrHdlM2OooX6LoFfZ+tDPgQsetgyv582Q
	 B8m7SD3EyfJc66ifpIj3Oasdp2SDjxFGgOnmHBkUZu6vZUWQ5E/HJGus5ScXEyjc+Iwbu
	 wy/oZ9uSLml/C9DmoUCezFf6JCLFPVDW7b3SunqVFqxgOdNfzOUqCDFm1R+OwV3b8u3m8
	 PzupBQzpdbHZ6z1t8rVKsrV8lJ/aOuWVRCKWODMk7JkE/UCqbYkUTV4BeMokWSsBJnLnq
	 FseQ6fiHhdlg4bt+bMBBXUBHZldl3ZgRplipYn7s+dPqGdS3nTVa4gPk371g2UATkeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891741;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=paD3FUxf/oX9OijmLpig6jr5zvh4SuKT5qNf8ciA82A=;
	b=jSes6aqxC0sLAAnJrBZ6NoAf35KxuajVLMK73xrVLstLwvO72D2yn09EUkWJi4C9ZwFU
	 691e3wZ3MU2VNVk3tZc8SQx/GQqIRwDb+obZ2tpQwES2XTSpmSK94QcX7EjpANdrfQqDp
	 yWiKYwwrpbHjZ0c24EjA3/NW1PiqyvfkZqb9WdTKaS1ITsX4hK2WQl7LR0+WOFicp9OcB
	 k6R4BUVFKUMoHkXplT852MnzSt2oXb8CNHfjDsXHMTwlUoAb3yU2U+cb/oDBSmxHb/hFV
	 Xd2mZEsgc4sKUZxYiKCotu7FTI0Q2IF+d0zXwt/d8WShJqUg9nM/1+phhNlYUBizznQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="LoXhLIy/";
	arc=none smtp.remote-ip=91.218.175.149
Received: from mta0.migadu.com (out-149.mta0.migadu.com [91.218.175.149])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C1A606A691
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 08:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C1A606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LoXhLIy/
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ySt4Txsq7zQxaetgL+PJzwj8DuhCsJIhtmLSff7rqzg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796891739; v=1; x=1797496539;
 b=LoXhLIy/Sxm7p5uXZjTmLSgdleiWdbp2TAw1G1Be9XgWXVAstBahDQ5pKNEkr09bflaWwQWH
 P2kKQi3vy6a6NvSeNrmj9OL4Z7Ht8O6BR8vGgw/FibScFpNIkQYd9pPcbgKHkIAURKLs7wWCXPr
 IKIsCvUecFIU1CsRl9khsH7k=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5c0296c6350676c6;
	Thu, 10 Dec 2026 08:35:38 +0000
X-Mizu-Trace-ID: 5c0296c6350676c6
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Will Deacon <will@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Quentin Perret <qperret@google.com>,
	=?UTF-8?q?=C8=98tefania=20Ion?= <stefion@google.com>,
	Mihai Moldovanu <mmol@google.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 02/18] KVM: selftests: Allow arm64 tests to create protected VMs
Date: Thu, 10 Dec 2026 08:34:57 +0000
Message-ID: <20261210083513.2257593-3-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210083513.2257593-1-fuad.tabba@linux.dev>
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The selftest library rejects any VM type an arm64 test sets in
vm_shape.type, so a test can't create a protected VM.

Accept KVM_VM_TYPE_ARM_PROTECTED, and add the IPA size to it as for any
other VM.

Tested-by: Ștefania Ion <stefion@google.com>
Tested-by: Mihai Moldovanu <mmol@google.com>
Reviewed-by: Joey Gouly <joey.gouly@arm.com>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 tools/testing/selftests/kvm/lib/kvm_util.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/kvm/lib/kvm_util.c b/tools/testing/selftests/kvm/lib/kvm_util.c
index d42e201eba763..96c1e70dba3d3 100644
--- a/tools/testing/selftests/kvm/lib/kvm_util.c
+++ b/tools/testing/selftests/kvm/lib/kvm_util.c
@@ -400,9 +400,10 @@ struct kvm_vm *____vm_create(struct vm_shape shape)
 	}
 
 #ifdef __aarch64__
-	TEST_ASSERT(!vm->type, "ARM doesn't support test-provided types");
+	TEST_ASSERT(!(vm->type & ~KVM_VM_TYPE_ARM_PROTECTED),
+		    "ARM supports only KVM_VM_TYPE_ARM_PROTECTED as a test-provided type");
 	if (vm->pa_bits != 40)
-		vm->type = KVM_VM_TYPE_ARM_IPA_SIZE(vm->pa_bits);
+		vm->type |= KVM_VM_TYPE_ARM_IPA_SIZE(vm->pa_bits);
 #endif
 
 	vm_open(vm);
-- 
2.47.3

