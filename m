Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548891;
	b=OhcdNmtQ2TZZohIXkmSR6OQJCQMUumjYFRFmeW9VMBwtnpRYxevUsnn/ftOYPeHSMfPK
	 lIOzLktuwVYqnVlfiLs2NPH7pIx5pl8qBcS6JxtEL3tUkVHM9L179XdI7U7sHPswWQOVg
	 QMHXrAJnA62BtZ+P/KzxeU/Dqv7vvPTNnSqM8AGG2xnY3XGERtzHe1h3npplL/Fq4imYl
	 jUtv6w3DlV0Mi54vRdZ6frPZ6lSB15ds+Dbco7RcqHmkA23F9nZHIR2TiAQF0oq30B3j4
	 MbOrJiR1Z1K/LFubC8JlO0lx8YvnhILQzFWrCrdiHAOGPjUTySyQkLhq4gpRj1j9d5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QeD4O+fRxAOQdZVzuxcHNAS8Iyxhec+9+0AUH5F2JQI=;
	b=0+EToZCOg/xvYT4/3ckUr4Zg/Vl02yAirik/iNvPRio/RbfRN7gZlHvgMxJr7YivLAGY
	 pvnLte6J2T048fYqz2b/mYQrGlhy6y6zZvCdK2R6xd7SmixjyvN3VP6FLEJ1sUeG9lOZ6
	 J9J9sGKAqkYGaJVxt2uig2pTJHhFL72+Cci4HGfXSi2P0xoSO5cENis0F4X72uO48CSgO
	 Z3SCIv5QQQzCrA49TNU6CbYhKCapmLyKST+zpe/BF6q0s2FCGPmtji6TtPsRrIHPrki0n
	 ikFHIOjIZj9Jzclnn4drDMHrmsfW05Uufq/YWEO5B8Jph37ZkhDz6edkE8lpg691CLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aEyhlYoT;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BCB5606A699
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 12:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BCB5606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aEyhlYoT
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4f16e3816a2so797731f8f.3
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 04:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798548890; x=1799153690; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QeD4O+fRxAOQdZVzuxcHNAS8Iyxhec+9+0AUH5F2JQI=;
        b=aEyhlYoTyYacNX13lvHGVgfsP8Kzqfs/jFxO4pAPZmRhuQgOLNzwl4SdGaZgUWx2mp
         prxTwjo4rfuxou+r8kF0YHV+bFPZEG04plySe+bW/gV3lYwB8fZO9OhqDEjv0PZbdjv2
         xfOatiPYgopaE7cX3fu4pHHPhtopSjJOogvBtYRq3lZQKLxM2Oh/VsSmnTLKEDD8Ok2n
         HK4eiYFbfl4IO2EyAIqM78Uj6Il2D2NTkpkLLh/xmFT2Uqnresr5d89qCL6e7/Fhqc3Z
         s82QEJi53HXI2Tr3JPtn7ElgU51XfJ7s72XjB3hfGZOzExqPj7QuJM6p6azZHwnMgVW9
         sMKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548890; x=1799153690;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeD4O+fRxAOQdZVzuxcHNAS8Iyxhec+9+0AUH5F2JQI=;
        b=csIvBkSnjJc8aQiQwz9p6dIo2uJ07eepc+y2rqkvDddkkJPgbpOIqYKU4YB4g8CuAW
         t7Zz5EAdwdbWrnGGlNrBbyBt1KiybU6fUot/Vx9DSpIdH/A8ezi2VFGivnf1vguML4oy
         X7FhI/BF4UZTtuZfQ1fvhC5t3wKZn/Fw1eJ0rA74DD2UXonDx9rcjG49iZiOlcK3Zmc+
         SvNWFw9aeCrxuKjNHvwexdpLoC2dT0EZy/spj8FNbuDLeYbjyTa7k3903QpU98jsh/Vd
         nowcan55huF1Buw5fbi9s0CAYh0tTflk6HnODmUpeM6m0apg5k5vzwQnkT5MUNyCpG3L
         Jbjg==
X-Forwarded-Encrypted: i=1; AL+hErGpIcFjmWZ8bDYiqxdEoXs0fVLaEXSLxDjJShwMcjLJ8OSOyQeJnJw1xMcz11h+FbJ+QIrpMlQP0/q2kbQAYqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA4/US9KA5U+DgcHf3b68NRK5QLU3dCt0udlhCYKfQ4U4IW9yg
	lCmEt+E6w5DNy83Hz7TzqTlkMhN6m0/BLgkOEoF1q9Zo3O1qErEKItSfQu1CVuBo3lMRnDBlmG7
	RMaCeaXI4fukeBg==
X-Received: from wrpt10.prod.google.com ([2002:adf:f60a:0:b0:4ea:aa1a:37ee])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:25ca:b0:4f1:5493:5cc5 with SMTP id ffacd0b85a97d-4f15493601emr21007543f8f.46.1798548889475;
 Tue, 29 Dec 2026 04:54:49 -0800 (PST)
Date: Tue, 29 Dec 2026 12:54:17 +0000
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
Message-ID: <20261229125417.3639792-3-smostafa@google.com>
Subject: [PATCH 2/2] KVM: arm64: selftests: Test irqfd resampling in vgic_irq
From: Mostafa Saleh <smostafa@google.com>
To: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kselftest@vger.kernel.org
Cc: maz@kernel.org, oupton@kernel.org, fuad.tabba@linux.dev, 
	joey.gouly@arm.com, seiden@linux.ibm.com, yuzenghui@huawei.com, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	suzuki.poulose@arm.com, seanjc@google.com, pbonzini@redhat.com, 
	shuah@kernel.org, Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a test that injects a level-triggered SPI through an irqfd with a
resamplefd, acks and EOIs it without forcing an exit in between, and
checks for exactly one resample notification. It fails without the
previous patch.

The existing level-sensitive tests cannot catch this: they lower the
line with a ucall before the EOI, so KVM sees the SPI active, and their
irqfds have no resamplefd.

Only run the test without split EOI, as a DIR write can trap while the
SPI is active. Also drop the claim that wait_for_and_activate_irq() is
only used by test_inject_preemption().

Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 tools/testing/selftests/kvm/arm64/vgic_irq.c | 65 +++++++++++++++++++-
 1 file changed, 63 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/kvm/arm64/vgic_irq.c b/tools/testing/selftests/kvm/arm64/vgic_irq.c
index 3cb85932ee85..cc3169defba4 100644
--- a/tools/testing/selftests/kvm/arm64/vgic_irq.c
+++ b/tools/testing/selftests/kvm/arm64/vgic_irq.c
@@ -29,6 +29,7 @@ struct test_args {
 	bool level_sensitive; /* 1 is level, 0 is edge */
 	int kvm_max_routes; /* output of KVM_CAP_IRQ_ROUTING */
 	bool kvm_supports_irqfd; /* output of KVM_CAP_IRQFD */
+	bool kvm_supports_irqfd_resample; /* output of KVM_CAP_IRQFD_RESAMPLE */
 	u32 shared_data;
 };
 
@@ -58,6 +59,7 @@ typedef enum {
 	KVM_SET_IRQ_LINE_HIGH,
 	KVM_SET_LEVEL_INFO_HIGH,
 	KVM_INJECT_IRQFD,
+	KVM_INJECT_IRQFD_RESAMPLE,
 	KVM_WRITE_ISPENDR,
 	KVM_WRITE_ISACTIVER,
 } kvm_inject_cmd;
@@ -339,8 +341,7 @@ static void guest_restore_active(struct test_args *args,
 /*
  * Polls the IAR until it's not a spurious interrupt.
  *
- * This function should only be used in test_inject_preemption (with IRQs
- * masked).
+ * This function should only be used with IRQs masked.
  */
 static u32 wait_for_and_activate_irq(void)
 {
@@ -488,6 +489,22 @@ static void test_restore_active(struct test_args *args, struct kvm_inject_desc *
 		guest_restore_active(args, MIN_SPI, 31, f->cmd);
 }
 
+static void guest_irqfd_resample(void)
+{
+	u32 intid;
+
+	local_irq_disable();
+	KVM_INJECT(KVM_INJECT_IRQFD_RESAMPLE, MIN_SPI);
+
+	/* KVM must not see the SPI active, so don't exit before the EOI. */
+	intid = wait_for_and_activate_irq();
+	GUEST_ASSERT_EQ(intid, MIN_SPI);
+	gic_set_eoi(intid);
+	GUEST_SYNC(0);
+
+	GUEST_ASSERT_IAR_EMPTY();
+}
+
 static void guest_code(struct test_args *args)
 {
 	u32 i, nr_irqs = args->nr_irqs;
@@ -507,6 +524,11 @@ static void guest_code(struct test_args *args)
 	reset_priorities(args);
 	gic_set_priority_mask(CPU_PRIO_MASK);
 
+	/* An EOI write alone doesn't deactivate the SPI with split EOI. */
+	if (level_sensitive && !args->eoi_split &&
+	    args->kvm_supports_irqfd_resample)
+		guest_irqfd_resample();
+
 	inject_fns  = level_sensitive ? inject_level_fns
 				      : inject_edge_fns;
 
@@ -663,6 +685,41 @@ static void kvm_routing_and_irqfd_check(struct kvm_vm *vm,
 		kvm_close(fd[f]);
 }
 
+static void test_irqfd_resample(struct kvm_vcpu *vcpu, u32 intid, u32 max_routes)
+{
+	struct kvm_vm *vm = vcpu->vm;
+	struct kvm_irqfd irqfd = {
+		.fd = kvm_new_eventfd(),
+		.gsi = intid - MIN_SPI,
+		.flags = KVM_IRQFD_FLAG_RESAMPLE,
+	};
+	int resamplefd, ret;
+	eventfd_t count;
+	struct ucall uc;
+
+	resamplefd = eventfd(0, EFD_NONBLOCK);
+	TEST_ASSERT(resamplefd >= 0, __KVM_SYSCALL_ERROR("eventfd()", resamplefd));
+	irqfd.resamplefd = resamplefd;
+	kvm_set_gsi_routing_irqchip_check(vm, intid, 1, max_routes, false);
+	vm_ioctl(vm, KVM_IRQFD, &irqfd);
+
+	ret = eventfd_write(irqfd.fd, 1);
+	TEST_ASSERT(!ret, __KVM_SYSCALL_ERROR("eventfd_write()", ret));
+
+	vcpu_run(vcpu);
+	if (get_ucall(vcpu, &uc) == UCALL_ABORT)
+		REPORT_GUEST_ASSERT(uc);
+	TEST_ASSERT_EQ(uc.cmd, UCALL_SYNC);
+
+	ret = eventfd_read(resamplefd, &count);
+	TEST_ASSERT(!ret, "Missing resample notification for SPI %u", intid);
+	TEST_ASSERT_EQ(count, 1);
+
+	kvm_deassign_irqfd(vm, irqfd.gsi, irqfd.fd);
+	kvm_close(resamplefd);
+	kvm_close(irqfd.fd);
+}
+
 /* handles the valid case: intid=0xffffffff num=1 */
 #define for_each_intid(first, num, tmp, i)					\
 	for ((tmp) = (i) = (first);						\
@@ -714,6 +771,9 @@ static void run_guest_cmd(struct kvm_vcpu *vcpu, int gic_fd,
 					test_args->kvm_max_routes,
 					expect_failure);
 		break;
+	case KVM_INJECT_IRQFD_RESAMPLE:
+		test_irqfd_resample(vcpu, intid, test_args->kvm_max_routes);
+		break;
 	case KVM_WRITE_ISPENDR:
 		for (i = intid; i < intid + num; i++)
 			kvm_irq_write_ispendr_check(gic_fd, i, vcpu,
@@ -761,6 +821,7 @@ static void test_vgic(u32 nr_irqs, bool level_sensitive, bool eoi_split)
 		.eoi_split = eoi_split,
 		.kvm_max_routes = kvm_check_cap(KVM_CAP_IRQ_ROUTING),
 		.kvm_supports_irqfd = kvm_check_cap(KVM_CAP_IRQFD),
+		.kvm_supports_irqfd_resample = kvm_check_cap(KVM_CAP_IRQFD_RESAMPLE),
 	};
 
 	print_args(&args);
-- 
2.98.0.rc2.307.g244b56dba8-goog

