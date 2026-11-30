Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028509;
	b=XF/Bfc4HGvzhtX6OO7N0kZVSoIDcvqPhp+nQ9hOZf0IzijdAzQxRhohD4lsQUuZdqe+I
	 yAWaHXay5+UkO5Rqq1hjPYmpOS6Hi/my2q6hWzliZTyWsII/GHiWW2g/t3aLHoIi02SUG
	 VcC/z1hkjjWSd/kXXHkF5UCuG71RYMe6aKv3xbr1kDDaeFytYN4lSUuUBlGvJTSQs+N/c
	 7TWwbjiaB+RvO/KvKrRcphPwyjT6R1goxSCjaybYlXZr9gRjjs5BysQ/yVfnmgn0sdcjy
	 adZT/BBEXfYOQDtSwlrwBznzZ/uUqg4j36F9eqGGMwFLXXv9kTmmRpiTtyMgIArMmlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1AboCuHyT/HNKRfIVcOuMV94guqhCFUPYw5L0V9TKaE=;
	b=fN9UJrjEFrtCyHwH2yAozCtp366StyVmHW80iPMj5jBJWe4/pOgwSypkPv4DghE6Jr7M
	 1vks5WRoUNOegbIGqUmCDJ9inGqYSyTF4JMEwFQYpSXNd+DyTAxSj5QrzATXGNN3r/sfB
	 R6C3BLJTqZjd7ZVOPCP1EYGyodXWtPysjMnBVZL/6jaG8RtuicE5aSUqt3BuvFfSs0f/U
	 mrRZcbVmhdIE1ppRJdRoEY/HfUAsR4/iwnmMK8aqRH2GvIaiBLvJX22CdnsxBjhoXFov2
	 /dWpokd4ecLQoiG8m8yhfPm9L5iTMRZ8lhHNBv7N3WbPcmk5DOewoK/XzMGhPgGVw/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=EjtrPYwz;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E8C606A685
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 08:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E8C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=EjtrPYwz
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso96321135e9.0
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 00:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028507; x=1796633307; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AboCuHyT/HNKRfIVcOuMV94guqhCFUPYw5L0V9TKaE=;
        b=EjtrPYwzbSzYIQg778cZghGELzp/i98TmAM/HTceoUrnyg1LmDqom3GG4yr1/C3ucA
         HYKZJUTxWwZmO3ExBSIvY1zBjApDhY2Ul8++/vdPjSv3Jk8fKHoNqjNr1DFFcVMdapjw
         40lsyi9OGn4uJlHergQowhiMeoIgWLbKCCcsOxVnETIrr602s8siNI/+Rl2yI3yt+bUZ
         dzbfdBlCgpnLeyvtb6/XcQpx+TTzIfGao7Mt69HMZQE4utEnpUnqmhK8ZEyk3Sx5QkMD
         /axBcSpiXWzwddCBmjapkUnpwVLBJBUhmgaxQxDEBNV3hD/vW3h4CJZufAt44I3PLyHv
         R+zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028507; x=1796633307;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1AboCuHyT/HNKRfIVcOuMV94guqhCFUPYw5L0V9TKaE=;
        b=Qhruo6OwkKYB8GR6mxzrTSBnutLxHRSSEKaCKBoamhdqF8neohof/qo+mkWd5uZ9qr
         j6SF5bujpG8fqK7G+3qU/Yk8yHp7zT0F2kBRJlR31RghxC9zQ9R4UA30l7GqJW1x6Eny
         AU/T8HCoxPV5iCP0q8qxYi+aRX4Y7EEh+2QSTv+P399InesLhzlkyp2CYvzxdhzModn4
         PpppxjHEs25nqG8yPt/rHJovSZ7TKKZFVNuG3nE02o7qyfoGdSdlx0Ks41Zy4r56tcjk
         WpP3F1uPJtPO78K7Cc3y4GaydY+7BF/4NPE6U6Y4DOeDL3DR74D4lM9dOccAeG+ynCM4
         6wyQ==
X-Forwarded-Encrypted: i=1; AL+hErFzH0ZsTDx75PqigkCkuIgs9BRq09zA/xG3v6Udht4j28ebXTFhrwLkzOmnHuBzArwPQvNnj5ekSuAy+lAsLo4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZvlbpO0xUT9QiN2QNlJh8aRujF7RFh1ZqaJ1aymjr7or8ibqY
	M8RILy1A75ldk4lobc8xfdTXco2ZbIJ6EV5PaS5Q7EMcR+7/9V2A4BRb27RVPgHvqD4=
X-Gm-Gg: AZFdTZegYtFzqaJcLI74xMwzUUMgDYSgFB++2+IzSSzhqG022YdHqnibeUDtNOPS7Ch
	D0aywuyhjqLs2tI1th+vAPtYcpvqNjL0a7QQ1QtGuPQOrMISndqpfoVZ/9oEjTg7zmEyhj/stA+
	Btpcg9VuJZ2M7Q10KiZCoDBEOgAvZ9xIlAnQWHWH70JycQWfOZ7M+6Oz5ZSaQkLTov8y3Z4abET
	O1i3cajMv1/OqCk7eIezWGuFM/dSNuH6JmYQyORcprKUDWfcQC8bR/6vk9pobgcp1ddoy2B3j8S
	66k28sqNBlXo1WJq5LPt0NPPImOJqY5zMovZ9neqX3D7gL8SQs8JvgCyyk6zuOh0Kpkki9lDA9Q
	q06qTv8fIEpA0OlC4jsmrue7znbNdFjpU1D8DVpQwR6Ss54hw6isF/76Tmxzxljvf7IxK+q2OzD
	V/1dfL4gv73Uo9CLJZzCf4F0J8dd3oVLRHy6bSNbssix1b2VmmK+bSug+xiku+vQCErzG8vQPck
	jpFeoYZNyN7xjSpXOtuH6kKF3re9lBtYU/FArllVeIEj+bBTZ2Z20vgesl7y2Zu/1iqW6AMleED
	h743xzsniwEUmleAuvY=
X-Received: by 2002:a05:600c:b8a:b0:4a0:20b4:ba93 with SMTP id 5b1f17b1804b1-4bb88818156mr653208665e9.16.1796028506625;
        Mon, 30 Nov 2026 00:48:26 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1660666875e9.4.2026.11.30.00.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:26 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:13 +0300
Subject: [PATCH v3 1/9] KVM: arm64: nv: Use a vcpu request to reprogram the
 PMU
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-double_exception_v3-v3-1-864856664b26@pereq.eu>
References: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
In-Reply-To: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Rusty Russell <rusty@rustcorp.com.au>, 
 Marcelo Tosatti <mtosatti@redhat.com>, James Morse <james.morse@arm.com>, 
 Sebastian Ott <sebott@redhat.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Sashiko pointed out a sleeping in atomic bug in
kvm_pmu_nested_transition().

BUG: sleeping function called from invalid context at ./include/linux/sched/mm.h:322
 kmem_cache_alloc_node_noprof (mm/slub.c:4679)
 perf_event_alloc (kernel/events/core.c:13522)
 perf_event_create_kernel_counter (kernel/events/core.c:14500 kernel/events/core.c:14477)
 kvm_pmu_create_perf_event (arch/arm64/kvm/pmu-emul.c:743 (discriminator 1))
 kvm_pmu_nested_transition (arch/arm64/kvm/pmu-emul.c:1360)
 kvm_inject_nested (arch/arm64/kvm/emulate-nested.c:2932)
 kvm_inject_nested_serror (arch/arm64/kvm/emulate-nested.c:2984)
 kvm_inject_serror_esr (arch/arm64/kvm/inject_fault.c:365)
 kvm_nested_sync_hwstate (arch/arm64/kvm/nested.c:2245 (discriminator 1))
 kvm_arch_vcpu_ioctl_run (arch/arm64/kvm/arm.c:1560)

The problem is that kvm_arch_vcpu_ioctl_run() calls preempt_disable()
and perf_event_alloc() does a sleeping allocation.  Fix this by moving
the transition into a vCPU request.  It is safe to delay the transition
because the request is still handled before the vcpu runs again.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-232776@kernel.org/
Suggested-by: Oliver Upton <oupton@kernel.org>
Fixes: ae323e035801 ("KVM: arm64: nv: Reprogram PMU events affected by nested transition")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: New patch
---
 arch/arm64/include/asm/kvm_host.h | 1 +
 arch/arm64/kvm/arm.c              | 3 +++
 arch/arm64/kvm/emulate-nested.c   | 4 ++--
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 0614c3b3a40d..6a22156c9107 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -62,6 +62,7 @@
 #define KVM_REQ_MAP_L1_VNCR_EL2		KVM_ARCH_REQ(10)
 #define KVM_REQ_VGIC_PROCESS_UPDATE	KVM_ARCH_REQ(11)
 #define KVM_REQ_RELOAD_GICv5		KVM_ARCH_REQ(12)
+#define KVM_REQ_NESTED_PMU_TRANSITION	KVM_ARCH_REQ(13)
 
 /* Bit indices for kvm_arch::flags */
 enum {
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index a148e80d0aef..fe5e4e47b935 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1310,6 +1310,9 @@ static int check_vcpu_requests(struct kvm_vcpu *vcpu)
 			return 0;
 
 		check_nested_vcpu_requests(vcpu);
+
+		if (kvm_check_request(KVM_REQ_NESTED_PMU_TRANSITION, vcpu))
+			kvm_pmu_nested_transition(vcpu);
 	}
 
 	return 1;
diff --git a/arch/arm64/kvm/emulate-nested.c b/arch/arm64/kvm/emulate-nested.c
index 39136a89d74b..ee71dfc4b861 100644
--- a/arch/arm64/kvm/emulate-nested.c
+++ b/arch/arm64/kvm/emulate-nested.c
@@ -2837,7 +2837,7 @@ void kvm_emulate_nested_eret(struct kvm_vcpu *vcpu)
 	preempt_enable();
 
 	if (kvm_vcpu_has_pmu(vcpu))
-		kvm_pmu_nested_transition(vcpu);
+		kvm_make_request(KVM_REQ_NESTED_PMU_TRANSITION, vcpu);
 }
 
 static void kvm_inject_el2_exception(struct kvm_vcpu *vcpu, u64 esr_el2,
@@ -2929,7 +2929,7 @@ static int kvm_inject_nested(struct kvm_vcpu *vcpu, u64 esr_el2,
 	preempt_enable();
 
 	if (kvm_vcpu_has_pmu(vcpu))
-		kvm_pmu_nested_transition(vcpu);
+		kvm_make_request(KVM_REQ_NESTED_PMU_TRANSITION, vcpu);
 
 	return 1;
 }

-- 
2.53.0

