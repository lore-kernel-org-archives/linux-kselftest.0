Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907328;
	b=a18dcQfTzLv7kcT++ZG5btBS2yXPTSaXgXY5kCKEEQanDThkevAHFobwezdpQuxW9gkX
	 8yk5vLEyMlbLi9EPDTxpChlV+kiz8i2BMql+4t5ZW15bqt4kaphRr3TDoNuNjntBhq4gr
	 txN/Mxktja4O143zUJ1qsG/lP8ibVua94gV5SfyRPD3IirtNBtcYBJFc/j4GYWlG2iFrP
	 bUNfxYAGW/hLylBn6uat+q7nwVmrJ16YqlNfhGoUtAGoME7mJJLZewPc+kQS2M4zH7P9Y
	 1AMjV5UPxH6S34IHD6bqy9ZHGLSAKkENMfnXkjbO3HhdNdKsWG8krWriwsKaHoOZ8mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907328;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=oixI5XJdOKPi/Vhn2iOKIGTSI4xKKRGH/GokBD3C2qI=;
	b=Zizx+6pJxS+WJUvwIIeJ59dcfPiIJXgMWfidlh8PdN1CwAEIEPe4WM4NetSBmHye4DVW
	 Dk8sUSYZOvl0R6Qyzp+gSQw/GvMFxgAs1rRX2IT35R+ccpIx+CZWz89CTCi+YjJxO5VM+
	 IOUTRrJ6zpkhqbqje7C5hckA34KnOwHpcV4ksOQOOtckEe8+ZCPFPKZgoZVj2ep8WNALq
	 rBktUBH3ECRHWd39oS1O1rwCblhRa4Qc+FmQfeqLzA18qHWKUVmce0ru/jytRCKqwkq2r
	 iaJi8aUaioPJuu8WZEKPNCpQwYFuoBz2HoH8YSow7G3kBpEk50/P0Gnv1DJ/0N5zATg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QS1aRGAx;
	arc=none smtp.remote-ip=91.218.175.250
Received: from mta0.migadu.com (out-250.mta0.migadu.com [91.218.175.250])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FEC606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 12:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4FEC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QS1aRGAx
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=oixI5XJdOKPi/Vhn2iOKIGTSI4xKKRGH/GokBD3C2qI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796907325; v=1; x=1797512125;
 b=QS1aRGAxXIwS/W2E9Cc620NCuWf2pSggBKoGetmRKBKB0Omn9ieAvMMf7+kkzDQ7pc8uoXvO
 t3eqe573E6tYNG12XmBRn6bPADvuYj2sGLHSyGW+iteG+d/HmuamdgT/TwKbsOHVau0WRgHfpOi
 6rMFWYkpmqbs1+45XYexnIPk=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0a29f42cc25ba8c4;
	Thu, 10 Dec 2026 12:55:25 +0000
X-Mizu-Trace-ID: 0a29f42cc25ba8c4
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso6590e87.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 04:55:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFGGxTlPB1WLeOVCgSr7K7GLlTK24yefmfIbOYyST8tD0cpNo/mQVkTgyZ6HUFAtlGSGG/K9oNDpWJzFMTMyfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1V1QxfmpPehOCaQatp247os7Vwq1fuYau0defOqqx5V/rN1QY
	SI6ug9zbfP+7Ew9RKNWT+MwWHVMCdlL45yKoCQY3mxLEjB4tQJuyMCX5IvatyK/gpdMKCk36817
	nWgk6SWAFvF/1J9UZXKGutJr/XvgxCa8oWG/ZM3BE
X-Received: by 2002:a05:6512:2c8f:b0:5c1:5972:4216 with SMTP id
 2adb3069b0e04-5c46add80e4mr109738e87.3.1796907320094; Thu, 10 Dec 2026
 04:55:20 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207142851.3709151-1-justin.he@arm.com> <20261207142851.3709151-3-justin.he@arm.com>
In-Reply-To: <20261207142851.3709151-3-justin.he@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 12:54:43 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwpve8Akoz_r-5w+pVxQaH4hd0x9HQMqT0eyHY_FT94VA@mail.gmail.com>
X-Gm-Features: Aa3M54qz-6FlByUeqaq4JUT4QAUsApKGgKHhi0P57YhSAb28So7bR76knB0ZWXo
Message-ID: <CA+EHjTwpve8Akoz_r-5w+pVxQaH4hd0x9HQMqT0eyHY_FT94VA@mail.gmail.com>
Subject: Re: [PATCH v4 2/3] KVM: arm64: Initialise vCPU state before KVM_PRE_FAULT_MEMORY
To: Jia He <justin.he@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, nd@arm.com, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	Sascha Bischoff <Sascha.Bischoff@arm.com>, Lorenzo Stoakes <ljs@kernel.org>, Dan Carpenter <dan@pereq.eu>, 
	Yao Yuan <yaoyuan@linux.alibaba.com>, Wei-Lin Chang <weilin.chang@arm.com>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jia,

On Mon, 07 Dec 2026 14:28:50 +0000, Jia He <justin.he@arm.com> wrote:
> KVM_PRE_FAULT_MEMORY calls vcpu_load() before the first KVM_RUN, while
> arm64 only initialises sysreg_masks, trap configuration, vncr_tlb,
> nested vGIC state, timers and PMU on the first KVM_RUN.
>
> Running vcpu_load() before then reads unsanitised guest sysregs and
> touches uninitialised nested state, allowing userspace with
> ID_AA64MMFR4_EL1.NV_frac=0 and HCR_EL2.NV=1 at EL1 to queue
> KVM_REQ_MAP_L1_VNCR_EL2 and trigger a NULL vncr_tlb dereference in
> kvm_map_l1_vncr() on the first KVM_RUN.
>
> Call kvm_vcpu_first_run_init() from kvm_arch_pre_fault_allowed() before
> vcpu_load(), matching KVM_RUN's init-before-load order. Keep the
> !kvm_vcpu_initialized() check ahead of an early signal_pending() check
> so that an immediate -EINTR does not finalise the VM, and document the
> behaviour in Documentation/virt/kvm/api.rst.

Could you reword the last sentence? What keeps an immediate -EINTR from
finalising the VM is the signal_pending() check being ahead of the init,
not the order of the two checks. IMO not worth a respin just for this,
but please fix if you do.

> Fixes: 34cfa9b3af17 ("KVM: arm64: Implement KVM_PRE_FAULT_MEMORY")
> Signed-off-by: Jia He <justin.he@arm.com>

Same testing as the previous patch.

Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
