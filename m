Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548890;
	b=0PAHODM7hxNRisJHLa4IwYn8F6kN5aSIMsasDi6rlfeJGtdZagURVF8oPqXwyx8hgLGd
	 CbhRGCyFJsIICSFrnaHo8sjAPAgzZOZTs/WIopAUB2MdQ/YI4/dyQlTOyJf0itRrFM1R4
	 xwhzgc3zWXEVVKMi/hHqygBMcRx3sDhG3J0SyX/dSB9KOYV0jsVCW0flA6n1HLBDdYSbs
	 E69f4wEalp2ar1I1SQfhqKJzLXTfdD4ddh8AORARrq6sI0cxs2Dgr91Lls6uhjyzSgCQQ
	 Y00YffwM8r3szmuf91KQxeRF+GqYocz96af72HEvfoV0TT8lENiM7XhZBrhvci1k+bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dm08kz+Wewyx7IfsW6xoYFP1Px7ZyKcfBWHSvC6WWwc=;
	b=3dKG7MiiflO4dE/NmdCO7ec3bcxNX68KRzrDUsNghKftKsNAhhN4bo0Jwq/Et11GHzsw
	 IOWsy0GN4P3BHt8hwAGnVELANWj4D5GAn/Kxtw6kiS/IAsSuERQCgIl8sDQHuv+GK6NrD
	 5zgcuCkASboh57CncY9AwRyabawL3/bKyWhRwj54aMTWHUWfzp2bkIdLeXed8aRbyxfXV
	 xCZKxiMneZbKDHhxJA49hgelq1byn9TLeyQ5q7OIB+ZdGB2JXpi46WMLbAYIOYswbd3fB
	 z6s5SNXxhOx/lVCfvuS54dWZi5YPU20IVSrCWsmX2r7WPEKcvjRGK9TlD5D6G8u3t0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CtBf64jz;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D35606A683
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 12:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D35606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CtBf64jz
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c55d3b13b11so612048666b.0
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 04:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798548888; x=1799153688; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dm08kz+Wewyx7IfsW6xoYFP1Px7ZyKcfBWHSvC6WWwc=;
        b=CtBf64jzd9DeztaddUZZpDIyoqBP0u9/FT/Tqf7iJsinRpoktQtXs1ZNfc+5tKh5rt
         QgF4F4EHqgPkd8LJNyYO+4HNo0iAYlff62dXl0++WXuQNiBgB1h5eOPHTE6nfCtW9ZFi
         Sl2fp8Lu7BcMEqhEy1MlkMlyd3Sh9hxYt6o8Z4/EEBLgxvKPlEOEgVr332FQ5X/yaoEc
         wsoJuOJZ+bSvhQZDQsztM2n3Tzo8MFFL/nfNaUmHS2AR6qkc2beU04hTyBaQlMkJJi+y
         cXO/wGN/Hsm45tbYnmEv34jvi+YKyJkF+IsWJ0imicmF/HlF9C/NPAlQZw09z8KmEcxf
         4c6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548888; x=1799153688;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dm08kz+Wewyx7IfsW6xoYFP1Px7ZyKcfBWHSvC6WWwc=;
        b=Z6xUaPyqRokaUy+e1O5W7DIRaIBWik4eY2PSUivwlvgoc8wUddasjxWlf7EMpvJk/S
         55TuwNtJKusy3KtwaVbPvpCKrahjPuyou4KKDtEWUEgIf36H4Vs5bCAZgAWvBaH55IsX
         qtkHbToRboqzRAHUfb2+K6mx+4QwtvgPtopaPFAXKjfN0uC7YlDT4pYwNWbP/hqWxlri
         jBr26iBbIfY3Va6ODbAF0oF+FLsmC2SlnbIcjGmAsRNr5ZLZ+EWNCgcmEXMV2zoj9v2Y
         m5eJXd1DL6SNwPSzpQacndzjyxy/dk3gtH+ulLHlHcV2YDRKbqgp8s9rq5zBtJNALxIo
         TThQ==
X-Forwarded-Encrypted: i=1; AL+hErEBKRXOwz5GqUdxftf1HGyGdnJjXOJkjh1Iczz3wJQPcFol2zXkTaNVvTCevaWFAHiMYTgdoHl3pFcuOhftFZo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+fGESo/UvrLxv05WliprU234gwMxUzBsT/jPIXEM2Q/X3PGKE
	/nGtBFYerDNiwJXeKz42K9w17dz0RowYwse/CTWworUlLONnC+ZchS+TJeV09XxfHSbUpC+serJ
	mh9myXdedD1XC3Q==
X-Received: from edpm26.prod.google.com ([2002:aa7:c2da:0:b0:6cc:b30e:6c55])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1ecf:b0:6d1:acb4:fb98 with SMTP id 4fb4d7f45d1cf-6d2ffabd01dmr12195052a12.14.1798548888165;
 Tue, 29 Dec 2026 04:54:48 -0800 (PST)
Date: Tue, 29 Dec 2026 12:54:16 +0000
In-Reply-To: <20261229125417.3639792-1-smostafa@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261229125417.3639792-1-smostafa@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229125417.3639792-2-smostafa@google.com>
Subject: [PATCH 1/2] KVM: arm64: vgic-v3: Notify irqfds on EOI even if not
 seen active
From: Mostafa Saleh <smostafa@google.com>
To: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kselftest@vger.kernel.org
Cc: maz@kernel.org, oupton@kernel.org, fuad.tabba@linux.dev, 
	joey.gouly@arm.com, seiden@linux.ibm.com, yuzenghui@huawei.com, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	suzuki.poulose@arm.com, seanjc@google.com, pbonzini@redhat.com, 
	shuah@kernel.org, Mostafa Saleh <smostafa@google.com>, 
	Punit Sharma <punitsharmas@google.com>
Content-Type: text/plain; charset="UTF-8"

When a level-triggered SPI is injected into a VM, the guest can ack and
deactivate it within the same vCPU run. This raises a maintenance
interrupt, which exits the guest. kvm_vgic_sync_hwstate() then calls
vgic_fold_state() and vgic_v3_fold_lr_state(), which inspects each LR
in vgic_v3_fold_lr(). If the guest has handled the interrupt, this
calls kvm_notify_acked_irq() to lower the virtual line and trigger
resampling, so that VFIO unmasks the physical interrupt.

KVM decides whether the interrupt was deactivated with:

  deactivated = irq->active && !(val & ICH_LR_ACTIVE_BIT);

However, the LR state is only copied to irq->active when the LRs are
folded, so KVM misses that the interrupt was briefly active during the
last vCPU run. The notification is then skipped, so the virtual line
stays asserted and KVM injects the same interrupt again after each EOI.
This repeats until an unrelated exit, such as a host timer tick, lands
between the guest's ack and EOI and lets KVM see the interrupt active.
Until then, VFIO keeps the physical interrupt masked, so the next
device interrupt is delayed.

Also treat an interrupt as deactivated if it was in an LR that now
signals an EOI maintenance interrupt. Emulated deactivations, such as a
trapped DIR write, still check irq->active. Add an argument to
vgic_v3_fold_lr() to tell the two apart, as checking irq->on_lr instead
is racy: vgic_v3_deactivate() drops irq->irq_lock before folding, so
another vCPU can load the interrupt into an LR in between and cause a
spurious notification.

Fixes: 1c3b3cadcd69 ("KVM: arm64: GICv3: Add SPI tracking to handle asymmetric deactivation")
Reported-by: Punit Sharma <punitsharmas@google.com>
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 arch/arm64/kvm/vgic/vgic-v3.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v3.c b/arch/arm64/kvm/vgic/vgic-v3.c
index 65b77fb35be3..38cd21171bcb 100644
--- a/arch/arm64/kvm/vgic/vgic-v3.c
+++ b/arch/arm64/kvm/vgic/vgic-v3.c
@@ -71,7 +71,7 @@ static bool lr_signals_eoi_mi(u64 lr_val)
 	       !(lr_val & ICH_LR_HW);
 }
 
-static void vgic_v3_fold_lr(struct kvm_vcpu *vcpu, u64 val)
+static void vgic_v3_fold_lr(struct kvm_vcpu *vcpu, u64 val, bool from_lr)
 {
 	struct vgic_irq *irq;
 	bool is_v2_sgi = false;
@@ -93,7 +93,13 @@ static void vgic_v3_fold_lr(struct kvm_vcpu *vcpu, u64 val)
 		/* Always preserve the active bit for !LPIs, note deactivation */
 		if (irq->intid >= VGIC_MIN_LPI)
 			val &= ~ICH_LR_ACTIVE_BIT;
-		deactivated = irq->active && !(val & ICH_LR_ACTIVE_BIT);
+
+		/*
+		 * The guest can ack and deactivate an IRQ between two folds, so
+		 * one that was in an LR may never have been seen active.
+		 */
+		deactivated = (irq->active && !(val & ICH_LR_ACTIVE_BIT)) ||
+			      (from_lr && lr_signals_eoi_mi(val));
 		irq->active = !!(val & ICH_LR_ACTIVE_BIT);
 
 		/* Edge is the only case where we preserve the pending bit */
@@ -153,7 +159,7 @@ void vgic_v3_fold_lr_state(struct kvm_vcpu *vcpu)
 	DEBUG_SPINLOCK_BUG_ON(!irqs_disabled());
 
 	for (int lr = 0; lr < cpuif->used_lrs; lr++)
-		vgic_v3_fold_lr(vcpu, cpuif->vgic_lr[lr]);
+		vgic_v3_fold_lr(vcpu, cpuif->vgic_lr[lr], true);
 
 	cpuif->used_lrs = 0;
 	if (!irq)
@@ -189,7 +195,7 @@ void vgic_v3_fold_lr_state(struct kvm_vcpu *vcpu)
 		if (lr & ICH_LR_HW)
 			vgic_v3_deactivate_phys(FIELD_GET(ICH_LR_PHYS_ID_MASK, lr));
 
-		vgic_v3_fold_lr(vcpu, lr);
+		vgic_v3_fold_lr(vcpu, lr, false);
 		eoicount--;
 	}
 }
@@ -286,7 +292,7 @@ void vgic_v3_deactivate(struct kvm_vcpu *vcpu, u64 val)
 	if ((lr & ICH_LR_HW) && !vgic_state_is_nested(vcpu))
 		vgic_v3_deactivate_phys(FIELD_GET(ICH_LR_PHYS_ID_MASK, lr));
 
-	vgic_v3_fold_lr(vcpu, lr);
+	vgic_v3_fold_lr(vcpu, lr, false);
 
 put:
 	vgic_put_irq(vcpu->kvm, irq);
-- 
2.98.0.rc2.307.g244b56dba8-goog

