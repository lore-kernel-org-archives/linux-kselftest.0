Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797987230;
	b=L7gMq/Z1PsI/UF1WbBDF+caSd2TA++Mwpeym6lc1R6oaL+qNxv1ewyYNZWIpc6E7x0KJ
	 pCrzQ1YeoGqJT5P3hscs1DYlLup+iOsJij5lnRto7oj/IId5baqI8Lx1h51BPz1e0XbgH
	 CkgUs8FvTldJ3Vt5xsP/qRvDFT9Ncms8UJpGqonQ2/0KTtaUrZUTB/8/r4M3rPlMpxlDn
	 G/R3Z62OVASsiSUfDBdrW3P1LeckbCNtVNS0GGMAAddbhrUQ960qxSGf9398+6PIVjCwP
	 +OBSgUWbdMTI9MKox4VNaxcTn7s0jIxmnVsxONDbLfbzwYnBFKfBkO5O88cOgG0Jbvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W7fAgFWhPEUJX8CLMyfisept+o+hFKKTGaSQ/MvEQrk=;
	b=O0sZETWLJeC4O1frtQbtaWo95VFEija3Zu+876YsFnnrBpuS4XpAzXFV/zEgRh7BSBJJ
	 Uf0B3RY5KmpRicXGpoUZJbXKMTa0xsyGEJQCTJMuKQTwvSIG7tCnvgyr8VdRgHVigJQct
	 xMoO8KUuZ1jOSgFEQRaUi3v9k9qd/aILTflCBFlQw4yLZ53rph6s4qkzk08+UCqxOKUvz
	 M6nDYQbKD6fbq9FAXBd4+SvGf62XApXuCrjq9p6fWACSlZTeUCLN129NS9txHPubEoOXA
	 TE5oagYusdUK7jmfgA7mss6qz1GZvlp/6DoxNo+pQDyNh1Weka+BRTHIo2fZkyw0Maw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQl8DLhe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02008606A333
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 00:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02008606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQl8DLhe
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-499f20c7054so775789fac.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 16:53:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797987229; cv=none;
        d=google.com; s=arc-20260327;
        b=npmghvxX9Y4ZIHBMIuZ+1cCDMFkOsoHXfSW59BCPQx5/b2VPKdHtwwbfs0pyhp79FO
         reLNTbGdjP0eZw2F5WJR64ZmCq+f3k5j2LjLBn7h7Bd82uMe6Ca7UmZA/zM+mJgLQb2A
         jWIjiWtFe16PIsLaAt8nKP19md9wLZZiE9zIlOYugjC5tA8b1wjwA2yvISSr80DeSQrf
         nkFOvgLGO0VYc+ZJaY4BqjKH6+JukpptwVmxM6oNHgmq13C7fo3PJtkvApThszVs15Vt
         KY8D1bp74AP6X4E0uO24fLOciCA1C5xITkr9dcpRW9Zapo5P+PIW5nmYH9xpp7RtllWl
         5Gmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W7fAgFWhPEUJX8CLMyfisept+o+hFKKTGaSQ/MvEQrk=;
        fh=4GZ15Z+FdAEyME+CDkgcUrOQbeSkDwLFR4aWC7d1dFM=;
        b=Y9kVh9x7JdxaQ9t+kTfNF9EenKKgfmqYKdXSjiDbt/RnYKcDtLzeO8dvRLBdjOms13
         2B27tWrsMTPQUR4frHOIQOTH9/k/BmAy6Hou4D5uX97lEpLPeVDed/b2n1+WOJOd72EO
         7jzSKpqcFAFcRRW1jE6EhwxT/B+qfcC2yJZcgnKyHFLm5S5VvNuR2lh47hpWKDCyEmkd
         UgxZwQS9n9jk2OPM1D5jWWw94I6JxecGTHRJJQaUO3tJWRRj/+iPS7BIBe8oINo24Zbb
         /QoAr1C9IesnoVzVSScLSOJ6dXpyS4dmy7BPwvG1B3JgldpIMtCDj64iCBxJXlWKtkQ3
         G08A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797987229; x=1798592029; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W7fAgFWhPEUJX8CLMyfisept+o+hFKKTGaSQ/MvEQrk=;
        b=jQl8DLheKkVaIC2IP1E8oa/2mYYfe1C1V+SoKWCCFKFX0fv0mfWBL5vmrsdcWQf1MC
         SM7VzrWYzm3k+K9phuX6l/u1bktFVFSYpwRG+JzrGerIPxK5sYM9oQZ+1BJhY5WxlpY4
         fnTqLFybUaDLqZVEfppALUcMkRMCE+o71RKWPcoE0yJPqdXZpLQwvG3AAqJbHaxuy9Aw
         wBEEgjcR0IRlS3kt0uMy2B3r4P3X9UfGodvrnKbxauJOPyud2fhshckYGoIB6pep8+/w
         OvTKZrItvmcN173MxMaaxDI3/wmb00NmoUtkphaGwuFpiY/yRJaJ0ZdSBrDM8ThIsEZa
         1BLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987229; x=1798592029;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7fAgFWhPEUJX8CLMyfisept+o+hFKKTGaSQ/MvEQrk=;
        b=bjvkcsi2Qg3gMl6GKiIKmDuy+eRhjtlsBQHemo7DK2lLa9R1237DBBYP1fCrQJVgL4
         uFlZkUtLV2N33hMt7P7KubNp93KqqIUdhPrZItvFOcV5YS/mK3Q/WoDxDDSMQzXbO2lI
         PT9ex5tRFLYQbLlHaCgZ019O7dDz65YPW1lWA4srwQHazz3m5vonpt8ITgSAO53+xGts
         AxopDpZH49D0fkKcAItmGSJh5yS5VZUSCjLrzjxtiV9PMJpIaHVyVkwmRr2hsXEpxrJa
         xcnejaLiaoEJSGnsTzjN+CnCS1w1jQaDQwlfmI5g/t0PmbEJyVtkTDk95kORyWmtIlq6
         vvkg==
X-Forwarded-Encrypted: i=1; AL+hErEdH+GoKZk5Z5lUuTYGWT42huLrNGyGXCRdlQaOu2c1BC1sEBGKP5MrfGBQveljVs5koUE0vnw+O4Z3OLhqNB0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSBiz6QKB6/rEMb+DRsy28iq0FWQI4Xd/doJG/zTx++2q38hyl
	F3EgMYoS60AHisTCj9P+RIfZHI+R3DMkeMYZyaN91tSNkuLk2GR6kcryVNjNLdwyL3rbVXTe8Gh
	IFg/pXTNItMux68dY8yM40F5rXsEPPE8=
X-Gm-Gg: AZFdTZf3L2jJLGqfsvwdcr47w/iiL+bYXACMBIASu/0xm+qL3ulou8Rqkf3TzI2Popd
	7bdbq9q/CAg7ZYeFqA1+737Uri8aVKPbHfhKwiMiTUFbl6Wlrt1PZKZtb/SgzvaOHvM+55W2OR5
	ZHdiVSR1sfY45SmBAFZ0bYUhGYoBRL9t9QZN9loWqDrjl2+0Hopkj05okUTB4ZOGoyZpopaAn8V
	MYSUiI0X67L6cTOaALcJXEoYfKAIXYjSgmgEDNTFZo4IvzbOpAq6hEkznANqWHoxOV/KH/jeQSz
	bnA7Cz6RB3FDdLyBi1r0lRIyZG4lzmmXbRi6GGAaQQ/Yw5z9JjL+fFgqoiPyXedxwqsbA1d8c9N
	zj47ElPdIlTkztEYKMKDbUG2L7oopE485Y+hW50P2oAlgjc2v3KwAX4s3GN6ywd3mwvAvdD6Oj5
	4LtO7PwixcBv2ftw==
X-Received: by 2002:a05:6808:350b:b0:571:846e:6f09 with SMTP id
 5614622812f47-589a2727c37mr3478014b6e.10.1797987228918; Tue, 22 Dec 2026
 16:53:48 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222230743.19188-1-priya13swarn@gmail.com> <DNROZXXLUD8H.2CEL9VIWKUN2J@gmail.com>
In-Reply-To: <DNROZXXLUD8H.2CEL9VIWKUN2J@gmail.com>
From: Swarn Priya <priya13swarn@gmail.com>
Date: Tue, 22 Dec 2026 16:53:37 -0800
X-Gm-Features: Aa3M54pRd2HDFHZDG14i98UVj6TC2fu_wgSKQFrXaDNd6i9Ttbe94eNb4KKoL2s
Message-ID: <CALwH25TbJQqdmn4T=3j9O7AAWuaes2ZbNDq3MjYd=PwA2=55Dg@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/2] bpf: Keep spilled scalars over a stack write
 at a variable offset
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, john.fastabend@gmail.com, sdf@fomichev.me, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks Alexie, Agreed. Real programs don't need it and the mask is an
easy fix. I will drop this patch.

Thanks,
Swarn


On Tue, Dec 22, 2026 at 4:40=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Tue, Dec 22, 2026 at 03:07 PM Swarn Priya <priya13swarn@gmail.com> wro=
te:
> >   volatile u64 v[4] =3D {};
> >   if (x >=3D 64)
> >           return 0;
> >   v[y & 3] =3D x;
> >   return table[v[0]];       /* table has 64 entries */
>
> The example is contrived. It's not worth 170 lines in the verifier.
> Change one line and the series still rejects it:
>
>   volatile u32 v[4] =3D {};       4-byte store
>   v[y & 3] =3D 5;                 BPF_ST with -mcpu=3Dv4
>   return table[v[y & 3]];       read at a variable offset
>
> All of them load today with a mask on the index:
>
>   return table[v[0] & 63];      r1 =3D *(u64 *)(r10 - 32)
>                                 r1 &=3D 63
>
> llvm keeps that mask, even without volatile.
>
> > syzkaller-based generator of BPF programs. It is the write counterpart
> > of patch 5 of "bpf: Ranges from callbacks, ctx fields, rodata and the
> > stack" (a read at a variable offset); the two do not depend on each
> > other.
>
> Patch 5 also handles u64 arrays only. The same mask works there.
>
> > - veristat on the 239,104 programs of bpf-corpus (clang-20 objects):
> >   233,325 load with and without the series; no program changes in
> >   verdict, instructions or states.
>
> So none of these progs needs it.
> I see one change in 389587 progs, and it's a selftest:
>
>   prog              insns               states
>   ----------------  ------------------  ----------------
>   ring_above_spill  1029 -> 1008 (-2%)  530 -> 515 (-3%)
>
> Focus on the cases that real progs hit.
>
> pw-bot: cr
