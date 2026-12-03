Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267331;
	b=k2jqnm1Myre3zYdEI6ZgDKX/xG+dAbXjVebp7PVVLpkPu+tFX2Ndjqd1UBqUgSxjEigS
	 wNZPJafPq0PDuWNtev0qa9F0ogxKiH3ct0FzA2C1y2oq0uFfQT4sOdylCfdz7nI504GtS
	 a10KOjyVlgxzgCJH8aXF1ty0f3xNuwPKYj4nWxtlUu+JV6wZe5hlGobHjaCPun10GEDUV
	 0uZ7MEgvxpAVE22zTK+KOVK/I7fMeOOo3ss1Sa9Kdy+JEFyP8GQXzwecavc/mhvzVxwyT
	 dXiXaSYsNcEAGqwh+ZZ2Wp8TVSwz2hcDY+ALa4VXzNjEqFJQcw1Z2lNEShLAlMWqQKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267331;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vqCW5PUMNPKnrfzbhTX1NX9dQ8LnbNoQF9yInqnjMwg=;
	b=XAkS/lXqh6WwnsTMq2KsYJpqMgIgYjfKAMuF/hw/gtq/C2e74K+vCv05b4ur5fnXYQ9H
	 4grpnz/5rxgeB3pW5NI8AcyarZBCPU7syqyLwJhhxQNhic4JfJZVF2Lz+6nclTyP5zAY4
	 JV5EbMamu5k+BEDnu647PJzIy8CscuMtbjHgsvU/hkp4LIfwA6vbJmKhyIYbi3gbrC7N3
	 vx/5hFZNOGMmMVASpCWFIX1fVWXc/73DvBJL6d3yPCw8dgVp3k6SoBcpoDywBuHPhZpz1
	 BnECRAygRKgVFTgfWER9aoX0ASFqAeeXQ9cLJixtbFPN54Yf7Hn1qV2qJCB2wd8BzVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6lbVcqo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 138A4606A334
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 03:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K6lbVcqo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9835F1F0089A
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 03:08:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267330;
	bh=vqCW5PUMNPKnrfzbhTX1NX9dQ8LnbNoQF9yInqnjMwg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=K6lbVcqo3NxuXmeR8Vcd1i/TuP0kdLCdyStxebA4dTgU9H/6Ofp7F7kPgZWYmeG91
	 sKgOE5Vn3CU4Mox45h8Bps7eA5yTpBIirxeDlO+45G3pLB59k3O+EioTd7fSzTfScB
	 58oOcRTR9IwsDAR9rjHCmqzA0NBXft3oq9Invl4f+jZh4Vf2FAE9MGTqlv4VM7tBtL
	 Nivm2PRStgwPZ5/UETgKydcdo+fqej/oomri9rFuuOzGEz45ZNR8UAFQMc/7cpXgaM
	 ZsoluLhmtI2mmGShL1DExvGYyBRob4xIWRlaQi7C0xtqjcbSTzEoO+EvL2U3WqFID0
	 4SdRa0DUHNprA==
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso19587657a12.3
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 19:08:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG0i3EcQyw50lxeTY7+k3E39j+vrYlVoIyt6wrtB34iuJmJNm2puSqFcMqKOuwFS9iP79Ig52aURnQfMS/TI2U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9inoDRnSdmbnna4KJ5Pe6mL+NyJKut88psN96CsgBPPijz37yc
	AO2tf7EUei/uRo64+A46FV57I5a8mB0SyrUtINY67bqyqOzwRNhN7YPMa1+adBwvWe0NSurQwKK
	UVWhR0F5X+50abXwAUc7h5gBLxGcmKgY=
X-Received: by 2002:a05:6402:270d:b0:6bc:a422:faaf with SMTP id
 4fb4d7f45d1cf-6bca422fdb9mr46812a12.16.1796267329315; Wed, 02 Dec 2026
 19:08:49 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126050352.1957454-1-gokul02k@gmail.com> <b5d4b059-6561-a68c-e00d-247566a081f8@loongson.cn>
In-Reply-To: <b5d4b059-6561-a68c-e00d-247566a081f8@loongson.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 3 Dec 2026 11:08:39 +0800
X-Gmail-Original-Message-ID: <CAAhV-H6MGz2WeXFER4eT5oa1Hccgn1fXboNq_cJrnVVyVJBNeA@mail.gmail.com>
X-Gm-Features: Aa3M54rr9cAKZnzsza_1cJGeelV5NFXwAlYbG-i8Xumcnnwpf_wTWC5XLFyFC20
Message-ID: <CAAhV-H6MGz2WeXFER4eT5oa1Hccgn1fXboNq_cJrnVVyVJBNeA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] KVM: LoongArch: selftests: MAINTAINERS coverage
 and a VM leak
To: Bibo Mao <maobibo@loongson.cn>
Cc: Gokul K <gokul02k@gmail.com>, Tianrui Zhao <zhaotianrui@loongson.cn>, 
	Paolo Bonzini <pbonzini@redhat.com>, Shuah Khan <shuah@kernel.org>, kvm@vger.kernel.org, 
	loongarch@lists.linux.dev, linux-kselftest@vger.kernel.org, 
	Sean Christopherson <seanjc@google.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 9:12=E2=80=AFAM Bibo Mao <maobibo@loongson.cn> wrot=
e:
>
> On 2026/11/26 =E4=B8=8B=E5=8D=881:03, Gokul K wrote:
> > Two small fixes to the LoongArch KVM selftests. Patch 2 frees the VM on
> > the PMU test's skip path. Patch 1 came out of routing it:
> > get_maintainer.pl did not name the LoongArch KVM maintainers for
> > tools/testing/selftests/kvm/loongarch/, because the MAINTAINERS entry
> > does not cover that directory, so this series would otherwise have
> > gone to Paolo, Sean and Shuah only.
> >
> > Based on loongarch-kvm in linux-loongson.git.
> >
> > Patch 2's hunk sits next to the one in "KVM: selftests: Convert comma
> > to semicolon" [1], which is not applied yet. They do not overlap and
> > apply in either order.
> >
> > Compile-tested only. Patch 2 builds: tools/testing/selftests/kvm/loonga=
rch/
> > pmu_test links for loongarch64 with a GCC 15.2.1 cross compiler, using
> > glibc from Debian's loong64 port as the sysroot. The binary was not run=
.
> > Patch 2 changes the PMU-not-enabled skip path, which only runs on a
> > LoongArch host whose VM config leaves the PMU off.
> >
> > Changes in v2:
> > - 1/2: also drop the lib/loongarch/ line, which */loongarch/ already
> >    covers, so the entry matches the other arches (Zenghui Yu)
> > - 2/2: unchanged
> >
> > v1: https://lore.kernel.org/all/20261123100701.1679376-1-gokul02k@gmail=
.com/
> >
> > [1] https://lore.kernel.org/all/20260428053204.1018608-1-nichen@iscas.a=
c.cn/
> >
> > Gokul K (2):
> >    MAINTAINERS: Add the LoongArch KVM selftests directory
> >    KVM: LoongArch: selftests: Free the VM when the PMU test skips
> >
> >   MAINTAINERS                                      | 2 +-
> >   tools/testing/selftests/kvm/loongarch/pmu_test.c | 3 ++-
> >   2 files changed, 3 insertions(+), 2 deletions(-)
> >
> For this series.
> Reviewed-by: Bibo Mao <maobibo@loongson.cn>
Applied, thanks.

Huacai

>
>
