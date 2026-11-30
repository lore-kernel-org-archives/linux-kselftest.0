Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796021816;
	b=37ce4KWbtXYGvHEwYWdnCCXpk58Q/o4tp8WB89sera6i79bUZClIPkd5jUBmlzMj0Qm3
	 /+dchhV9u/vkW4O5TpRhf7PSWrL7Z8Al3gqIKqZpx8bkI24kZlro1DWVz8ODWlMo1FOU6
	 tnw7pMVCO6oZCz3KlIdMxiQEHDNtPRfenDcB5ANRAbALf+lCer93AjsiU9U+xH1bAg728
	 EaCbS/vR5QpJ7YJhcb6XgbR8dYjLyIw+ZPHD39rOeuyKmTmdE09Q3syeH+EjaHo/OvDoi
	 u2AoYI3xPTvjv3xTY5nzGxjbllxyj5lbJjiPPL37o2VGoI9eNX2yNj//W0Kym1RfwJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZKDzT2VGW/6wMfCFye2BqT0W1v7iiUGk3Q0UHW1aM1A=;
	b=JvStJmcgwFouLCKcnrvM0tYrQksU8DVdPsUXo8jy+iNQuzyXdCru/zuDOofYXLPF4iI+
	 Rcc8bXguM19enbq2oO5fc0drGLFwrsZdWoJDtrankLMQakntmR5KlfQD9CaNPSX9+y+Pi
	 q7HK1KeOovqzCAFWsmSy/gOhR7+3rI68D7TIImNHUFUP8ObdfTtXiL09nD65l+gxLRRDE
	 F5zUEFF9DUkT5jE/tHxZiXXJarmkr7XrbcSov7uE2Yt7VZNIi2/oAeh4SZ45vIht6k9gI
	 rEa1n/sefp1DyneLqQYkcQ3DGC12pamWcL8ZaYk9PFQrlwIS15hkDxcZ43a0tPiDgJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KkFNkCX9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8CC606A32F
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 06:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8CC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KkFNkCX9
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8631e07b756so5702263a34.3
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 22:56:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796021815; cv=none;
        d=google.com; s=arc-20260327;
        b=pSLdhOxL0cayYMzYxXelVCEwnoz9HYfWg1BTJAJRgQEwVkuTDqKRQ/FdoSXe9c3tH3
         mVN3pxUeA0H2XvIOA9qm9uojiI5KOG33tCoswKv3uBNSxBrnCvexyli9ME7LGOosj/gP
         5fcSePrjrgae91H2QUFoJjKMvjgLrP2hSMDoxw0Zmj2GHnK9IdGwXFt3NeBcCBCapVhZ
         mKJK+XMectXSlXInmqo/R8UXYgywXdIZT5CzBDA1x2lcZ/ztoqa0R7W7WnnU5MXBn3fn
         OIQy5tf6hsShOtHLR9HThTd5yz+DY3MePnw/kTzouJ9MrIRtsuYzbYjROzdL0HkAhhLa
         vLUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZKDzT2VGW/6wMfCFye2BqT0W1v7iiUGk3Q0UHW1aM1A=;
        fh=Iwck7vHe43f7IZvn7Jmg4IN2e9IhrOMTJ9WgeV+dVBE=;
        b=DGtfP4fSxBkXpO9iSFKsjOJ3prFdBj164VZv41igMrC/+YztrFrlzL9YlFTJcGuTrj
         gJGsX27/EUyq7Ly0A5fnTtsEUCoDA6wzTZjOriO5EcVlCVrsld2RGyR6FYDAmjqHWTs5
         5xpV0i5NIefnIRR6v8s/peFV1//eAvJi/SnQySwSz3782tIIlxtU3hR6Ugpqja8WzYmW
         85CFypjfEpKIknpkwW5OsrzWucxD6WFUiTl6Tw3zw05/NXvIJ/YEUN0XRrUa/SPSjaUE
         rZ2Z2wdSAVNOEhSRRWHXYJXnqupT+aqnGAGQauSaWAQxK3NSgWFMDkTV2Zbjgb1mktFW
         y4Vw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796021815; x=1796626615; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZKDzT2VGW/6wMfCFye2BqT0W1v7iiUGk3Q0UHW1aM1A=;
        b=KkFNkCX96twdjLosvGZt74slRQ6jlvsKzFbagsyUH6L1AdOcPaPIP3osUZ/nDLZNlm
         kkIwcmi2+7WcMpQCLFBeMQ/J0FK/0LuJidW7bO/QFzBBM7LcC8J2jQtZAlDZW4O23EQg
         B/teDRrqWOAV1ceinTFKvvDG7IHzpK/COOzilBU0sa2stxCoY4GphKZW/eILuqGySAb0
         +o6DrN1nHlmbeknpcCdVlXDLG5XPku3o0c7Y2V8C/38+kQtutr/K7Z6Zaj8z+ysbD3T3
         UaBHo+KmW3ODpZhgN4mt/XKXDun/oziMkWEBShgesZUHTg1WsY3qzTKAIkj/6Ktvjrxj
         ioug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021815; x=1796626615;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZKDzT2VGW/6wMfCFye2BqT0W1v7iiUGk3Q0UHW1aM1A=;
        b=kGcpYkinObpjagNJROht0Az6EsozpNNRCmFD7YC8z0wZLdjBaVRRcqnS7clr7thIph
         2fvMR2JdjCvlMMySQ1Js69z1WRQ6T5Z9Zv3Bh2YjPdw5FlL45NTY4rWnQc2ym3hpCVFG
         kDjCkCiw0uLCnrl0kGd5RB1UgqSL8KE6egqGXekSCsK5wJ7LuvX0TKEzyqj1G8hvIe6d
         QqK9EsTQl3ryZSjq9EHlXT4t16q6blwEhxYonrbWsEOQGxU9CVfD95SuY0siIl3mBrY2
         imlXAJvWNn7dXi3RYCz6JzdfQn0A0b5zOSumBaj2DfWgdlMH3UMw1NI/kmG0LOEhWhRl
         v8Og==
X-Forwarded-Encrypted: i=1; AL+hErG+o7xGdBvCEPGm2fO6kwuEGZ8JXhT9B7XCHZ8TzBkJUhJ2OYAUUJOnLou+3yFrwB0A0wPNYxcHhx2/pe6owjw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cjOwGy+ByIMMtVTRVWRS56ql4d44mGuM97bISb35UN89v4+7E
	B3ElePqG10kLBxtOJBuZ5qHLomxlfDaagoFHgJobInSmSjWPoPHfxb1BfVRx5jRw4eSHJJtF8np
	wuWQyw0OLKfY7p5XgfMgn5dM8bKJo4cKmJ5XcnMVdbg==
X-Gm-Gg: AZFdTZeLlr+UApr1Iv9nBSCZSEXlnlCHfDv4BngwDL0iQA55SKutpmvnAP5DuNxuFiS
	u9+HY89XRUJQTxjwfZEWIc0A1HLGlC3iExLZqLYyRb4SCJkBgMMBAlAtec2uGmtDqaMCDUhXn2E
	8LuDgPoaGcKMn5+NM2lELAQOcFlGcQlqrJ5ginqL8fPXlhI7nsJfatwV1f/3SarNZrKqoXC9Zfe
	Y4pqc2IDuSCdFNtvbFideLX4vpNzzylpxkqFi8mxawEFAKP4UA5p1+/mPtkt4KdM5ijW7yhJoXF
	a4R2Aab2Fk+ig8mwM4fFg+C+3vzi1SIpWSAUoJe9YWoTBiLL8J+SviCbc7JbAw3bxsevVZFUO/9
	rcfHo+UqP2ng5Tk0NWQtqjos+XR3FdUbyb+Z0tEH7yZU=
X-Received: by 2002:a05:6830:2b11:b0:862:a48e:24e1 with SMTP id
 46e09a7af769-863159e0b2emr31696005a34.17.1796021814725; Sun, 29 Nov 2026
 22:56:54 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130022929.71748-1-cuiyunhui@bytedance.com> <0c2c448b-0726-4ea5-b772-70646d8b51c9@huawei.com>
In-Reply-To: <0c2c448b-0726-4ea5-b772-70646d8b51c9@huawei.com>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Mon, 30 Nov 2026 14:56:43 +0800
X-Gm-Features: Aa3M54obQp_U2UsdgYDIe_2iEx-tI5qYZVCcRNBwfWVIIYS16lsNHrBr34E85OI
Message-ID: <CAEEQ3wkhVy1Zo5pW_JMi7tC+CJ0dzwe+v_DscZNVToyybE+rRA@mail.gmail.com>
Subject: Re: [External] Re: [RFC PATCH 00/13] resctrl: Introduce a framework
 for logical control IDs
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: tony.luck@intel.com, reinette.chatre@intel.com, ben.horgan@arm.com, 
	Dave.Martin@arm.com, james.morse@arm.com, babu.moger@amd.com, 
	fustini@kernel.org, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, 
	dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com, 
	shuah@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, x86@kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kselftest@vger.kernel.org, kunit-dev@googlegroups.com, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jinjie,

On Mon, Nov 30, 2026 at 2:15=E2=80=AFPM Jinjie Ruan <ruanjinjie@huawei.com>=
 wrote:
>
>
>
> =E5=9C=A8 2026/11/30 10:29, Yunhui Cui =E5=86=99=E9=81=93:
> > Some resource controllers can accept a wider request-ID namespace than
> > the number of configuration entries they provide. Arm MPAM PARTID
> > narrowing is one example: requests carry a PARTID, while an MSC maps it
> > to a smaller internal PARTID table. A future RISC-V CBQRI backend is
>
> We have been working on narrow partid  for a long time. Could you please
> drop the patches related to MPAM narrow partid?
>
> Link:
> https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@huawei.co=
m/

Thanks for pointing me to the v10 series.

This RFC focuses on the generic resctrl logical-control-ID framework.
It is not intended to modify or extend MPAM's Narrow-PARTID
functionality itself.

The idea is for generic resctrl to provide a common lifecycle, with
each architecture backend integrating according to its hardware model:
x86 retains its direct-index behavior, MPAM implements the
mapped-controller interfaces, and a future RISC-V CBQRI backend can
use the same framework.

The current series is based on next-20261127, which does not include
the v10 patches, so the MPAM backend changes are implemented against
the current code. In a subsequent revision, even if v10 has not been
merged, I can use it as the base for the MPAM part and rebase this
series on top of it.

Thanks,
Yunhui

>
>
> > expected to need a similar mapping from request RCIDs to controller-loc=
al
> > entries. Resctrl currently uses one ID both to identify a control group
> > and to select its hardware entry, so the smallest table limits the numb=
er
> > of groups exposed to user space.
> >
> > The framework uses a logical control ID in generic resctrl while each
> > architecture selects a hardware entry according to its own model:
> >
> >                          generic resctrl
> >                         logical control ID
> >                                 |
> >              +------------------+------------------+
> >              |                  |                  |
> >             x86             arm64 MPAM       RISC-V CBQRI
> >         direct index        MSC mapping     mapping (proposed)
> >              |                  |                  |
> >        hardware entry     internal PARTID    controller entry
> >
> > Without controller-local request-ID mapping, the same request ID direct=
ly
> > indexes every controller. If g1 configures only A and g2 only B, g1
> > cannot select its private entry in A and B's root entry while g2 makes
> > the opposite selection. Each group therefore consumes an entry in both
> > controllers. Controller-local mapping makes these selections independen=
t,
> > so A needs entries only for the root group and g1 while B needs only th=
e
> > root group and g2.
> >
> > This series gives control groups logical IDs. A new group initially
> > selects the root policy and consumes no private entry on a narrowing
> > controller. Its first explicit policy write allocates and programs an
> > entry only on the affected controllers, then publishes the
> > request-to-internal ID mapping. Controllers that have not been configur=
ed
> > continue to follow the root policy. A same-value write still creates a
> > private policy, so a later root update does not change it.
> >
> > Entry reservation is completed before a multi-controller policy update
> > and mapping changes are published only after the entries are programmed=
.
> > Group removal maps requests back to the root entry before an internal
> > entry or logical ID can be reused. CDP keeps separate data and code roo=
t
> > entries so the default policies remain distinct.
> >
> > Identity-mapped architectures retain their current behavior, and I/O
> > allocation continues to address a hardware entry directly. The generic
> > framework supports both direct-index and mapped controllers. The RISC-V
> > backend itself is outside this series.
> >
> > Base: next-20261127
> >
> > Yunhui Cui (13):
> >   resctrl: Introduce interfaces for logical control IDs
> >   resctrl: Add prepare, commit and abort hooks for control updates
> >   resctrl: Add a release hook before logical control ID reuse
> >   arm_mpam: Record PARTID narrowing capacity per MSC
> >   arm_mpam: Select PARTID narrowing per component
> >   arm_mpam: Add an internal PARTID allocator
> >   arm_mpam: Add request-to-internal PARTID mapping
> >   arm_mpam: Apply PARTID narrowing to resctrl control groups
> >   arm_mpam: Separate request and internal PARTID limits
> >   arm_mpam: Map CDP data and code defaults separately
> >   arm_mpam: Add kunit tests for PARTID narrowing
> >   selftests/resctrl: Add a test for control ID allocation and reuse
> >   docs/resctrl: Document logical control IDs and hardware entries
> >
> >  Documentation/filesystems/resctrl.rst         |  88 ++
> >  arch/x86/kernel/cpu/resctrl/ctrlmondata.c     |  38 +-
> >  drivers/resctrl/mpam_devices.c                | 857 +++++++++++++++++-
> >  drivers/resctrl/mpam_internal.h               |  25 +-
> >  drivers/resctrl/mpam_resctrl.c                | 288 +++++-
> >  drivers/resctrl/test_mpam_devices.c           | 619 ++++++++++++-
> >  drivers/resctrl/test_mpam_resctrl.c           | 172 ++++
> >  fs/resctrl/ctrlmondata.c                      |  28 +-
> >  fs/resctrl/rdtgroup.c                         |  18 +-
> >  include/linux/resctrl.h                       |  17 +-
> >  .../testing/selftests/resctrl/ctrl_id_test.c  | 380 ++++++++
> >  tools/testing/selftests/resctrl/resctrl.h     |   1 +
> >  .../testing/selftests/resctrl/resctrl_tests.c |   1 +
> >  13 files changed, 2470 insertions(+), 62 deletions(-)
> >  create mode 100644 tools/testing/selftests/resctrl/ctrl_id_test.c
> >
>
