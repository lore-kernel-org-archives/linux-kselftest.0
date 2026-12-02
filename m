Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796182505;
	b=lA0L6nu7AJzxUJmtjruCihZ3XgWXPKV5fijWmnEvXtQYf5rP+1JOAemEaRuSVCU4xNN7
	 YhujCtK3XGrC8ciw65a8JsTCLG2GT2q7fHP47OO3rwKqh+IFx8C5Sxsrgytnb8tdMerFF
	 yLCVXLkrUMuiQNT3976cwYelb8k9HAKsGUG76I63Gap9sGlLXko5f89C2LTEd932nd/ct
	 z23gcCM38tlb+RfDaYoc5FKV37/zrgo+cxFlNOt1h65+0/KAwcb85XQTSetugKKdEyNQy
	 wnWW+IcUCmlrSzY8vOTq0VZyhHA5I/NXXbt2FQ+oxI9AK7RJEFIrggL6J5Ox2rQ2BMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:Mime-Version:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jrrb6jRg+5Zynk3jdCbcwPMVfjicfYja0XXA0Qox9Ro=;
	b=G3duvhy3oIw4ql2xbXR3Q6UpoaSudlIyZ7ZGDM9ld6sU0cy5XOr5hM79wJtviMvo3od8
	 4RKDUO6FOrCXphGmt5CXFzXcMAuUewnUb/m+uIIB1QMLMSopUAocob7eqZ4V7zHM38ZKQ
	 sr+spIMhSt8M8GDUwBD/a2wNpZVT8t/cccA98W70kCdbJgLpJ1on+pB7LgYQwLbo4leVf
	 qWQNOsc+B7J2un/cW5Xwsv9EPgl+DZ7d2XydbHzsTkIbhwrNoGgnJBmwEEq7otEawWgtN
	 gc5JVzFJEiyrtd62lhfEaciQU0MZFRAAFjzE71RYiAsHNX/KMjqeqLFS45UV36AECqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="b/avgfeV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB82606A32A
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 03:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB82606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=b/avgfeV
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67c58f18765so10020739d50.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 19:35:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796182504; cv=none;
        d=google.com; s=arc-20260327;
        b=sfKlCLuY5c3Qo8vmlfXHsVDHVdtfJGbFXEMcHG5yRwSehybPlWLrO0/W2MKBAqR1vU
         P9k3hsfhVzRVe/neqxt1ImUivqqt26hmyWaExC5FnjhXZ0SYlw6p0jFTov75GD9osDoK
         tkPJ8R5EQ02bZqAGbzinczBgNmd7U+0xaBlZJv5r7TRfLzWAwW8cnZO9SOMwYLobbn4k
         xAtWpeBcUkpMn3W47nEcOnBQsTfvAyP3jsaA9IT7qhpYiV9wfUOSVTmBspiuleNSdCbp
         hWPvTQOr2gJFiaSQMfCljUhuFZFHlR58yMR0w1wYxfx09jf/I8k6zL5+O9vYA3UDerYP
         kkYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :mime-version:in-reply-to:from:dkim-signature;
        bh=jrrb6jRg+5Zynk3jdCbcwPMVfjicfYja0XXA0Qox9Ro=;
        fh=Vp4nlW/Brt5/8BIkYpvad8t6/QVQUA6uk0VGMcDyAcw=;
        b=KzvMPGFFlEb1W6eyfzYYafbKFZb95QZvSli+1A9trzkGFPUsDi/NJlsCNUAu+29e6e
         zetBFX4TaKIB+1BSykDO5fqN2Dez1ebG/Y4mtR+VUOg9MLsEtNrwK4ypnD8O9X/sIvPr
         E1iEwQoDvT4k55gP43yteN0sIasKlP2FDsm3o9qpBKUGWEAPVZ5M0ah1AWEZcN1b7Qzk
         /PtwgwE/ATQwNnggB1jm0eZLNwRYwyLHl/VM8asMtfxPSBl/eAQyY3g4by5XQelDScIB
         NisCfa8FPvxh3MEcjWROJqC/Lcz7FB8iIcmtuwLmKJC+nCW4HcB/jl2juipjhZ1uj+4r
         M+dA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796182504; x=1796787304; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:mime-version:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jrrb6jRg+5Zynk3jdCbcwPMVfjicfYja0XXA0Qox9Ro=;
        b=b/avgfeVSnsOLIN78Jrk1jpc3Jcw3YpjIJVaR8GgiMIQcoiW4E0jBO3WK8aYn8BKNv
         Dnt5/H0OPgoMIOBmcllZ8UK32yzwTl0vpiUp1JnF7JppnWiRM+HKlH3K4AHPQjnOb6uI
         UB2Hc/RUl1kja0Wjqu9VBQWYOo9U7kAcitM8J1Tdi7gTJtBCNa/t/5xZgz0js4sAV5UV
         C0gTSInO+Mggd8hhaKRXoG9kdiNJ9RxTH56ZyJudm21y3SBbSteJ+5Nsia9cKiwJdZMt
         AZlU8FeuNHVnlk4rrEXp1dEgUSS/hxfnMaI0m1dIs2fBx/FkyVd3FexVeY2X5M2eIHfI
         XHxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182504; x=1796787304;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:mime-version:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jrrb6jRg+5Zynk3jdCbcwPMVfjicfYja0XXA0Qox9Ro=;
        b=lnW4BQTTUipDaTceXA0YyWEg9QZuQ/2h8ZT7cgcuTOB42BXgKsSDMqJc+qa+hnVKXt
         QqdYqwoYm0wgr6ZdSlMPb2KkhOW53mcuODq9w5aRiLf+giyhVnULGvxQlkhBlcwEWafK
         YZ6guY2uqvBacuBypITl0ZMuzechcsSpGes6TyUCoV3Fq3m3kih6q/ILCPJKyBMg3A5i
         EVaEk5mAFoROf+xf7w40xiaj1yj2jrdV3Xu8ZGA6wDJqucCQ70Mse6ZTcPnx1lhK7z6W
         15hkekWF3CzA6vpakBY3Q2XyaT60y15NUx9eewjMkEJeAQ1rTQ1bJ3opz+tvrfTrOrMd
         BJsQ==
X-Forwarded-Encrypted: i=1; AL+hErG2R2XnN+EnFBVqVm2VJvk0t+x7gAiMRYwZmhj2VltaobwTrfLaggFc2IJV1EEg7RoxvBBZWd2senoLaM8x/ak=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sunQN7skI4NcOnHMFGxK4B6n8jht1jvOhUuicHSNRzX3rY2zI
	wlEP8Bpen0o2X3IhfJSaLgy7c8RPf33KbGjxwimpUllD3fwWLUEu3zJOPZCJftHp+yOUNXvQsh7
	VBy/kUa4AgMUESsCr1czazq4949LfM4G30LTVIHPgSw==
X-Gm-Gg: AZFdTZdxSDcpVAjay/ORbEXEqU1eexuJyffi28IwdYMMhk+m6/AXYShDDvLY1sWeMlr
	thdVeE8x26GoWNTHJlP0S1ghDeyryROhTeb0JU67GtM97xWFrL9Ia1pZ9R5UMneMb0cDEmJu3TG
	f7qZqBXLxCqCTphHIjL9NTWxoIzlqEq7cynvYG/ibL8b95EHrly3xSb/Rvzn7DJ6OX+CnOogwx/
	SE89TsJ9ZnLR1OQtXm1WP3rtjFh3ZE4xb1jq7vSTw7zf1bSZbvK9fvnW3TMsByqDVE6dp1OikuE
	wGEmoFZLeXAZvK2Sd5lCq5ozD7a02DYf6m9zQkCUOcu/yBGS0pz3GyBQp2NpdpbDSKclBMGAb6I
	4o9OYHl5P+BbxJlP8LJz2+9BnfeDqldH2SIo=
X-Received: by 2002:a05:690c:e3f3:b0:8b5:633a:d5ac with SMTP id
 00721157ae682-8b5633ad6b9mr96961567b3.94.1796182504195; Tue, 01 Dec 2026
 19:35:04 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 21:35:03 -0600
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <69a099c3-082e-43b8-82f5-122d32df5eff@linux.dev>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119120824.13969-13-zhangzhanpeng.jasper@bytedance.com>
 <20261119120824.13969-19-zhangzhanpeng.jasper@bytedance.com> <69a099c3-082e-43b8-82f5-122d32df5eff@linux.dev>
Date: Tue, 1 Dec 2026 21:35:03 -0600
X-Gm-Features: Aa3M54pQLKVOwp4EmEnJcuz13pWfpfTDtqJBCvIyW2mYBcDRiuqmFzhBgJjKt6M
Message-ID: <CACnXVnfdFzyqsMCkrAMvuQmMPMFP6LuAwoRBREg6SKpnyBhBOA@mail.gmail.com>
Subject: Re: [PATCH v13 06/11] riscv: enable NMI-safe lockdep irqflags tracking
To: Clement Leger <clement.leger@linux.dev>
Cc: pjw <pjw@kernel.org>, palmer <palmer@dabbelt.com>, aou <aou@eecs.berkeley.edu>, 
	alex <alex@ghiti.fr>, "himanshu.chauhan" <himanshu.chauhan@oss.qualcomm.com>, 
	conor <conor@kernel.org>, "anup.patel" <anup.patel@oss.qualcomm.com>, cuiyunhui@bytedance.com, 
	"atish.patra" <atish.patra@linux.dev>, peterz <peterz@infradead.org>, mingo <mingo@redhat.com>, 
	acme <acme@kernel.org>, namhyung <namhyung@kernel.org>, 
	"mark.rutland" <mark.rutland@arm.com>, 
	"alexander.shishkin" <alexander.shishkin@linux.intel.com>, jolsa <jolsa@kernel.org>, 
	irogers <irogers@google.com>, "adrian.hunter" <adrian.hunter@intel.com>, 
	"james.clark" <james.clark@linaro.org>, will <will@kernel.org>, tglx <tglx@kernel.org>, 
	corbet <corbet@lwn.net>, rdunlap <rdunlap@infradead.org>, shuah <shuah@kernel.org>, 
	yuanzhu@bytedance.com, "yang.susheng" <yang.susheng@zte.com.cn>, 
	linux-riscv <linux-riscv@lists.infradead.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>, 
	linux-perf-users <linux-perf-users@vger.kernel.org>, linux-doc <linux-doc@vger.kernel.org>, 
	linux-kselftest <linux-kselftest@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cl=C3=A9ment,

> Not sure if it was already suggested but I would fold that in the commit
> adding SSE itself.

Agreed. I've folded this into patch 2 for v14, so the SSE entry uses
NMI-safe irqflags tracking from the start.

Thanks,
Zhanpeng
