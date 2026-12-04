Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374103;
	b=wuqo9fH3I94K7oLWDzRoxgf5w2iws16P7DHaEIn5M03ql6lXi//EOXTSt+mOcUQki2HJ
	 A/cC9SiNOrroCIecnkPdSzlk+//tqZsRD1HZycQnLT/V5Y+JXwA/C7xT+mzIorKcXBIjl
	 2jyo0Q6GGQEvlDjXTGStvvUlATpmReiFFnXfWcmElYy85It7rG7jPqRWWkpEQCkfWrvHx
	 5t9XyNJ8JKP4t6CfBmEBWWgZ8yF+foqOftpfq+pds3TuASkREfbD9Cer4MgzRHOrCn8DY
	 J/0DM3STJF+cg+95Xg8KvR//EXfOEKUD4DgTKOuFPDWVm8hXMMMUYDILH790GF946Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fa68+9z0FXsZwd7X17lgZ6l6h7ds/0CDZkPrXWHcsAc=;
	b=Y8KDXDpsmnuPjyiTak6WHHoNwc1ch4J+rD8WxFKFNscz6c9PyeECfsJakQUQH7r1bALN
	 eW0IwB8MvAhDmqptYqqR9GmzALc5jATW8IkRVY/0poHnGNUjc7WwAvsI0C7Le39xKj5dj
	 /QW0ZawdkuEkLuI4URsg9RRapoBWrtJM51oOWpE8tvo30PvUxHqGcfRdt7fBrPaw267qM
	 uD5BWbZmz5Z+pQa9N1MhL50vgZjDwISw9DM/6xvnjj+HItqGOAw9HmcM963QnoO+3DFn+
	 GGikOMsISQ734iO5VVrBFHqm37+5jYu91PGErRHJmg7Yu3td7dyNT6eS+49I08uHpIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MBjua2Tb;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DC1606A68D
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 08:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7DC1606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MBjua2Tb
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48e3b22e971so323495f8f.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 00:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374101; x=1796978901; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fa68+9z0FXsZwd7X17lgZ6l6h7ds/0CDZkPrXWHcsAc=;
        b=MBjua2TbZ0HpLFIHMfUQOVMFqu6yoSZ37C6RiAz0kzd0THwID9rXJs9mcsnsJuq/1E
         +olh4/F7KHE57667NqaEZK2Yadsyfe87AFP1py7e/uuIpzJyHXV9+4LTOYoArLWoHapS
         /YSyyInWJZ2prYgmu0OJkGyUPscQWxdMo0xgNsWabfbZFMoSR20h+qWSBj9qMF+rUyx2
         DwNwgRPztW5ilSGMhYxzGm+r2V9p8SXITiz46L0dDLpcKk1UJdpU9oRT+5JOJtSMGCrB
         MczhZ5nfdR77leUy8odkwKbUzI7vxdizaI3qjbFYjgxp9026G+PElT8YeiZCF6lIg4GR
         GkJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374101; x=1796978901;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fa68+9z0FXsZwd7X17lgZ6l6h7ds/0CDZkPrXWHcsAc=;
        b=LCdhLG1FD8IKlj0/75HlOZpV5ulaGnktlfxLyD9ZaEqUeN5U6haWtOEC9zygTkggEJ
         j+r1tjH/WB6udM66D4jY9bwc68ziXOczmnmpqQt0BljszlNbSLiMk6mBZ3ewdeYgTory
         y77OPrxe8SulrdczNOr7w15Govdvy99siHjvEZ3QE7uyRAGK7UN+kCH+jg3e7VS2YD1+
         XvrUdGS0/1wrNLboTzsFyrbupw5DT3KQCY0oTPC0QPT+VGpJt/acXqzA/ZyZiBDeqj++
         WY0Lxan8a8ExLNtuAP+ZSzHU0x9Lt8rCaPjklCmzXt8h1UOBBs7sIxGqfLdBoTMG0Elq
         +eQQ==
X-Forwarded-Encrypted: i=1; AL+hErFkCgdL5nhb+YzJD9mrZKER3JIJkSKRFa1iB86kj0L+rJtrEzrQutKWM1GW8RKuzK9dcLnIkEvz6J/HP2PSi3E=@vger.kernel.org
X-Gm-Message-State: APuU4Z86NnD373AsoRdpeIq/ao2HElAInpCTvcX/Qp394gKebQINvDkC
	a97nWXf3qLWW+RBXH8VPflrAivWPKVTxU4+KD/ALaA2xk29NwigAmXcjVWdYtbh7ShE=
X-Gm-Gg: AZFdTZe92LVQbEuoK/FYHSfFP4OiwCbPF0hjYJWUPkRdKMUSuvrM+QEOqDVG8iGWUhS
	0rBKlMR4Or4Ea3YgJaaMGQjwxX9HyeLWF8GSVlMAf8t2LCi40WoZvesw7KUX8nKibpSrkGw4cbH
	DJTkPw3owEKTmaeiHo8+6cpHflvsmIynm0hfUA6+HI1c1xidgvEZhJeJLap9y4n3HX/vjdi+fPe
	1XN2pUYkuz4sk8GTJLfcXKEdZLwAVx+s9AiwGSUwpbviDW/BjTizQOPd2JhVa91VDYBsfmZFHeI
	AKBx0e53zd8nc4An/D7IaEbdnVr5Q1fP8lMbdM0XhMZx3e1xqlxqscEvorqEn3S80UK+jzwCj4B
	YxKM2OvA5RKyksAHnvdCzJ+psP+WnggE/XZLa5JHr34ZOkhmcbi2StLxle6r5DbJDtrKaUJGX7J
	uaQ8ahMpAZFoVyKD7FM9k6Ag65sfrmInQkDnllf6GbhYqvYillmNRFh4KsW39ouirHuadeYjfiw
	Jfy3KyDuzMsKQkpPJJluAmzKySO0OXw/+KEuC5HmOq1fNvlQ8cTRFpC3D5hnSFN31Giw05ZkOnd
	mY3et8x3bcH6Uah+bqs=
X-Received: by 2002:a5d:64c5:0:b0:4d0:ceb6:cbc1 with SMTP id ffacd0b85a97d-4d1e8dbce3amr2827944f8f.14.1796374100816;
        Fri, 04 Dec 2026 00:48:20 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3923941f8f.32.2026.12.04.00.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:20 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:06 +0300
Subject: [PATCH v4 2/9] KVM: arm64: Drop an incomplete MMIO access when
 resetting a vcpu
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
Message-Id: <20261204-double_exception_v4-v4-2-523921511673@pereq.eu>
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

When a vcpu exits to userspace for an MMIO access, the next KVM_RUN
completes it.  So for a read, the next run increments the PC counter
and copies data from userspace to the destination vcpu register.

A reset should cancel the MMIO read/write access.  Otherwise the next
run will copy memory from userspace to the vcpu and increment the PC
which skips the first instruction.

Clear vcpu->mmio_needed in kvm_reset_vcpu().

Fixes: 45e96ea6b369 ("KVM: ARM: Handle I/O aborts")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: no change
v2: new patch
---
 arch/arm64/kvm/reset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 10eb7249aa9e..26081d273408 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -199,6 +199,7 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 
 	/* Reset core registers */
 	kvm_reset_vcpu_core(vcpu);
+	vcpu->mmio_needed = false;
 
 	/* Reset system registers */
 	kvm_reset_sys_regs(vcpu);

-- 
2.53.0

