Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146397;
	b=MNSKvLPJX6RKA+lNez50DlUe+bUnVeb+oZV+Bo0aU517MGcYnjYDEoXH/47yZbso6L0K
	 GYU+ChNAIvXHz1l1hd976HYA8Mihv0V2xt0ggh0vUXKMNk9nTB/aybizyX+aA8eQ/r+xc
	 Uw1irUItPQh35yXryRWkqml05EEVLlVaPrcZliu6NY2oMcAYo5F8y5qnJ0N9p9PFqRJDN
	 1+5ndlS+GMpJ03Z2tq7h2fqmO8wQNGcvzW3/xZT18Z2anZCfgvudZYw0ybWsq37AJZHhh
	 kdbZZ+mFqqY3arNeC1+AgVHmsPd5DjCCsZhaNJlvB9vxuwEQsvOYKTwxBYimXZMGGoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146397;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=pAqRzrWUcvmLyIeM/f5+NC2/60LW5DJ9TQLKAz7E49w=;
	b=WxrJI1McEgeLV70pug55iV3PqhCp7niZMrttC7zHQttj76nOBd+3PCLV+Xyq9TvTDWPJ
	 s1bnpijACSLaArHBp+0/voxUhWcbrwdBEUqiZF6TAdsIZyNjdKI6y63YtWv/dAiC+bzHY
	 qPM5FMhPL9PR2ZxIEpfIlz8SC415ZEC7jOlY2e0Xcvf8nBtDEg4RyhdZamQYhs7+G7Qih
	 asnFpVTcVmCScQH+DknnmBl5NdrSOh5lZ/cWSCaeJqVlbJlVESaH4vi4czFYOKL1CFSLx
	 hl233I9dx7iqmf6jfGcCNb77E8LglxIwpN7N0WmnwFSlB7Xk0twqt+mqmkz6vmlC+vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j3VyRnhn;
	arc=none smtp.remote-ip=95.215.58.186
Received: from mta1.migadu.com (out-186.mta1.migadu.com [95.215.58.186])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6E1606A33E
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 17:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E6E1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j3VyRnhn
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pAqRzrWUcvmLyIeM/f5+NC2/60LW5DJ9TQLKAz7E49w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796146395; v=1; x=1796751195;
 b=j3VyRnhnK38j/EBAsBrsAV1nvNkvl8UwTB5k5z9DlwvgLFZkgZLOFT7Z1vJVJIuMdjQ8Zvob
 lo6BjBbLwBJD0GARjmBRqrlX/R22kASmadNwxMW50P1IGQ1uw2X1PiJ4IUEH3Uns93im58XD4cq
 XidWPgEJn4MzOBAuqOzZKPog=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fce7f1eec6828628;
	Tue, 01 Dec 2026 17:33:15 +0000
X-Mizu-Trace-ID: fce7f1eec6828628
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso25888e87.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 09:33:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH2dfHP9UgU6tiY8pOFp7froO1EDziPM3x4zmd/MIUkVR1JaHoR5q/kvH70LGCVytbaNbPWP6SKd2Esqc8W5Ik=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Om+ihRqcBW2mCkiOf0AAbbzduyj1DfcGoaJxq0DIuZSojEs8C
	PtU9OONok86p2OTJD0Q9nUUmy1TIjf7qEbiGbhW4llF9p5Cr5fedqMzWvR1dhZi3B/a3iZgsXGL
	ecA91QMKlBOvtvJocyA2j7CmlClw8RYph8BKMxejB
X-Received: by 2002:a05:6512:1325:b0:5c3:48ca:9591 with SMTP id
 2adb3069b0e04-5c348ca9617mr449610e87.8.1796146391027; Tue, 01 Dec 2026
 09:33:11 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-vgic-rdist-index-v1-0-1a2264239600@gmail.com> <20261201-vgic-rdist-index-v1-2-1a2264239600@gmail.com>
In-Reply-To: <20261201-vgic-rdist-index-v1-2-1a2264239600@gmail.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 1 Dec 2026 17:32:34 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzvc6D43PkCBWAyo-X4W7=-WTK1VFJo9zdFncH7EaOLAA@mail.gmail.com>
X-Gm-Features: Aa3M54pN__OVCcjACT6HJpjXzOWbsfOaOmRWcsiQ-It60s4nXD_N3SkKwnxhUJI
Message-ID: <CA+EHjTzvc6D43PkCBWAyo-X4W7=-WTK1VFJo9zdFncH7EaOLAA@mail.gmail.com>
Subject: Re: [PATCH 2/2] KVM: arm64: selftests: Test redistributor region
 indices above 255
To: raffaele.tranfaglia@gmail.com
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Eric Auger <eric.auger@redhat.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Raffaele,

On Tue, 1 Dec 2026 at 08:30, Raffaele Tranfaglia via B4 Relay
<devnull+raffaele.tranfaglia.gmail.com@kernel.org> wrote:
>
> From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
>
> Check that KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION uses the whole 12-bit
> index field: registering the first region with index 256 must fail with
> -EINVAL, and reading the characteristics of the non-existent region 256
> must fail with -ENOENT. Before the fix, index 256 aliased index 0 in
> both cases.
>
> Signed-off-by: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>

nit: you could also test the third case in patch 1's message,
registering region 256 once regions 0 to 255 exist, which is the one a
VMM with more than 256 regions hits.

Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
