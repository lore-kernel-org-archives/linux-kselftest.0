Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374111;
	b=OMt9iCicJx3yeKTsalD2ykaAgh3IChLL5vRxXT2+YXbkf1Zy9mWB0h30BNsL3rpTANjl
	 gN/rkXHkL5hIHkXhltoL+bGKABmDixjl6XrG6KXruJ0qogJB03CYnIicSup9Dd3KKdbFd
	 rNnMsbaIUpumBZ1Vvuby9FDKuU2okixbbMYjdbiN69S4MrjlVco0BjmDU6HDit0gJrRsW
	 N8IAzCeBqdInj2z+7wA4+5ys241qGWWrntfzJ6XtrdlnrachFocDNAWz6Qc+PkW/TB/Su
	 m0zz5fcQezyX8j77RJRdFIk8CX5oWZRP408VAQWWIxMJSzlpHOTALQinGr5DujDS/3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zFAbSv4cznoPaem/O+hsty4xOKijYEkCsxbjv+BSZ9k=;
	b=4/fzTR87dX/h/0WXI/pMui5UpUDFFV7ddkMRnMM377hh5898XSKVIc3z6kmyyg/2CwMN
	 PwdhKGsQNIzl+zEtqLiTKrfsJvkms7cREESh9pli+6HA3R/3D+5IwjQH+Cztf0zEG/gu9
	 skdvgKSKXC7HFSRQijCZpsLX90YCkigskPM6dxpShEPFo3FyX1D/C1RSvRglOZ8sMphCq
	 JClzUW4qP+La5EeFMA3hU4zlEBTTJ3aiBsWxAfjnGHYDGMg4OmRZEG0MYddAbvoKo4phK
	 cQzDBN63+pwP04lNzWaFQ0HIjXNNOt7tEh7p5gEFVZesmdbDDhXKhZ8XKupuC9eLalA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=P4b5PzS1;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C0A606A6A6
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 08:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C0A606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=P4b5PzS1
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so5957205e9.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 00:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374109; x=1796978909; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFAbSv4cznoPaem/O+hsty4xOKijYEkCsxbjv+BSZ9k=;
        b=P4b5PzS1tB/wXC8wEqqdhXuJ46s5m1gGtfFsGJgF2eHcZamvzp/BXUUQPxmMNKWO2M
         tBLGxL1buRWZ/uHx72iIogWIP9aDfHjn84WZMvkcZO1ChHYmMWAo3+NkEyuu4Kv4fAhv
         NZzKrK8s3w8HQdHcqW7rMccUvSNsK/GtQF4Dm8JvlfB0Z6on+S89HGpA9ddZOh7LAfKg
         gUVUkMoOM9/9EmVJcmVsh13b6hd1/uh46T/OJY+Zs/yqhq4P/t8TftlfBXjsQYfSa3x6
         PfQBru+TaXB5FjJFEGglXlLs/Hvi8UjRyF2NOYecFNMNcaSIt8Gh+Ch7OHGuQPnlIycc
         R84g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374109; x=1796978909;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFAbSv4cznoPaem/O+hsty4xOKijYEkCsxbjv+BSZ9k=;
        b=wSnp4B/LO04Su6r/Q/TSUdd/pQLTOa9rXZkscanBYvz7x00RoEe36W3AkDGWe5x/nf
         NnlOC3H30z/YukkZmKJIh5ZkxnpxswZZkGktsllf0G/aY1FdUeSMyb26T6mL94ga6rKK
         KCeK4pS4ofrI+Yt9GnnODSTUZlL4mlD8wd4+0HgaznDsYRZi1zA2SAgxxdWPp8B/sWCv
         4D/I03q2MyzJXmmkvcpotlaE9A9FHOihiFNiz4lR1RpXAQmQY99WY0MF5Fx6MfUPKkh+
         fuzfAbqjuUjUYdbgM6sfWFJncdwhHlS0mPm0Dz4W+sQJ07c0Atg1J8/FW7bMBi875mF8
         z34g==
X-Forwarded-Encrypted: i=1; AL+hErG624Z8nmJLHzZuG9a1NEvFDeOyCihgQbCeNF301Y2gvmTFVr67/Z5SLUqCoGnIFFAcWinLuzF5i77wQih19+E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4/JFTkghYr/5m0eCYvl62RDWJwWA9/RrF5PaDp2i4b3WMUhn6
	6lBGLblewp2Sp4BwL4XHPcoyaMl7L8DJJEBEUApo12nHIBHxfqti1J4KtRurEs4FMT0=
X-Gm-Gg: AZFdTZcZcOo1ZaD6RqSGydz7Q4LF6UyApOyn+AGFoUQczP99Xyn9HiWoEBy2/l303EB
	vUfnTSyqRKNPJoNRoUYHMnkKALu/dCxsuOvQgBgfvfhJY9oaezBmN6ya/UaLnQmV2WV0iVjBzzK
	/o6LacrwzhzV19lHe40qZuRhlDJZaY8GAcUsNn8+qPV9fCZ2NqH/2UBSCe88D2AkN64e70E4irg
	3M6N65QMqukDa/EMerNifzsb2i7MedX2EV1ErCT/kH6vZB/p2tV9jE+cwDSLsNsMBOLsv9vSBYq
	kgQ51OWzg/bVh8pgv1URavCH8idIefnzDAAss+XbJXIYOAn+C8w5nMhYsqHSEzX6cI7Qmi9nX9+
	zi3Yyk5j/bQKI8nfyBtUmlVho1gPgRAVWfcI3hWXtr1chA9an9Vzwy8vKoXR+nVHNawRBeVMA1K
	tOUZDBRabPNLsL3w/Mgz0EgDLME5fc0ZgBEzCWuk6ZIxvTeRXGJJStvZEcViB6+7j+ZBXRMhTP+
	EeSJt37xvduLZZSD5IBsL6Fy+G4t0RIrRwaRH9NInW+AH1z523gpeRWMNyRigMsFkWSJep+gN/S
	yVcv58O1Ai5XWW648KntdFttLFwf9CoBX1WjrnnI
X-Received: by 2002:a05:600c:6291:b0:4bb:abcd:4233 with SMTP id 5b1f17b1804b1-4bbeb8bb713mr22940815e9.19.1796374109328;
        Fri, 04 Dec 2026 00:48:29 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm143303625e9.8.2026.12.04.00.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:28 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:09 +0300
Subject: [PATCH v4 5/9] KVM: arm64: nv: Discard nested SError in
 kvm_reset_vcpu()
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
Message-Id: <20261204-double_exception_v4-v4-5-523921511673@pereq.eu>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
In-Reply-To: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marcelo Tosatti <mtosatti@redhat.com>, 
 Rusty Russell <rusty@rustcorp.com.au>, James Morse <james.morse@arm.com>, 
 Eric Auger <eric.auger@redhat.com>, Sebastian Ott <sebott@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Vanilla KVM stores a pending SError in ->hcr_el2 but nested KVM stores
it in the NESTED_SERROR_PENDING flag.  Clear the flag for nested
SErrors when we reset the vcpu.

Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: no change
v2: New patch.  I split it up like this to make backporting easier.
---
 arch/arm64/kvm/reset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 4b1917b48edc..1899d927164c 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -206,6 +206,7 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 
 	/* Discard a pending SError */
 	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
+	vcpu_clear_flag(vcpu, NESTED_SERROR_PENDING);
 
 	/*
 	 * Additional reset state handling that PSCI may have imposed on us.

-- 
2.53.0

