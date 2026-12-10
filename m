Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796936552;
	b=qrcFQl62ENdzvSDmKp71/vH7Gc4IJAPDpAHwOmeaQPtS74ZTWvOBu2ayl1vek0khTU9K
	 97XUKtbYFCJdM3aNMN4Qu5IBEpVNI0DYuyQagMHj8NrqetkHvBTehHKSA++ueBcfTEPGt
	 RQzmH4p1pPvoyA0mGNR3iOLTAOm7v51GdsNqb0WUS1OnJkXie+x3j3c1e1Qd5SIQ1xvoc
	 DdSrEor3jC0vny012OQrHM3CkupXBQ9TpiYvt3XUuUD15+0vH/g5p48sSUzd4Z2AzZHdh
	 dj5Ze0aPQbvTwZekobrwKT5EITWh+0Sd35/pFin2kPK+ZPOS9lsOATjKAmECbN5yhTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vCd2XYaGP8Lolq3fJ9XPV9mO7yxbXfwHI9UjcN7nFQM=;
	b=YG/6wN6Ik3Mo2j6eS+cBpMCUBajy9rZvO64TO16ZU2dx0FE96wqMnfaDfuOkSyU91yEM
	 ttUUBb8QpMjK8s7sSynsPEJ3bCBrJ3DJo4RY8U/Deu482i2owgaNv/To/nMweBePTLgC3
	 yI1b3wvksyJ/3M5UeN/8trGJX79NZJUJjdAaf9hfvh8j4F4IejY6dApttBpHL9Rv2SrdK
	 cc087xtkqx9b7zyX73DJPDTTiqfyt+z9zF8QWcv5nCp97ZP0NAjVl0C76od7SBedwTXKa
	 PHXkh2QFH9MhwQdaUUvtWjQSrNtKl6xmhreHpExCWUoePlPZMXZ5nnHVVRPeGXzAmpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGp6zBHx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC22606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 21:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAC22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGp6zBHx
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-4b190cdc9feso169001b6e.0
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 13:02:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796936550; cv=none;
        d=google.com; s=arc-20260327;
        b=JBf5dkLhozJLeIUWF2pl28+j72WidqiTmokzrkJ7Z2OpxnRzMmYDFELPUC6p29G1HH
         C4k48jihkJ3AxfP/hOQo148aLXlMR7AjXnbqLeI52xsROCC12CoADRQoPxPxPVhyQkIX
         C4l7O+T+eDrS2N6kXu6a+aKiWOQBPCfq9NkNWATX2pqgGwRi1LtKMSk6M/BmuXaEXvGh
         j0TAg4vh5hIs/Dzqah7YTOp1IRT0hiwETfzD9ULGVjIp4ibKq1gWBozXc8Pg1bwpQuLc
         Z4VNmbggnv3dZL/moQ33KpiP6E88AUuaPISV7rCJpAtsaUVmH6nod8mH8ZS2ZqKPRKbK
         Am5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vCd2XYaGP8Lolq3fJ9XPV9mO7yxbXfwHI9UjcN7nFQM=;
        fh=Q9y9hlrUA07e98Lh1UA97BL6CLuQ+NUTel85n1MUM3Q=;
        b=MoZJrWjtUaIpf+31FNZqJg2j0PmfhN68vNjIH/4D+Cy1A7eeII6OfBoExwlPxFd1s8
         1R9ZB688fhcwRQYDLKWbOc4rwLtpcHMixj+IO/RFlR3dfLd63A8Qqh+w8IZT0OIfl6QQ
         JvC42K20yYFKIrWGF+2syTMMci6fbBv3/TbiwSXuxdDt1YsmuEZ2QTnEbJlBLkJFS3MK
         p6HFv2aTCumz5rjQg/5miATzs+4L3numIcN3RdG+1Bc87b5Ckgf8fkZNn51Adxr0Gr/d
         TWSlBDujSTm2FVFXExGwlQfefFUCAM68qS1Xk9smOGiJUVEby++GzLBF2cIW7zQlolNW
         H7+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796936550; x=1797541350; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vCd2XYaGP8Lolq3fJ9XPV9mO7yxbXfwHI9UjcN7nFQM=;
        b=qGp6zBHxcbgrlExrJAHDhP6DiwtkjZB7/RuX732S56Apg/d3HjjxBY5JNjl7gD8B9n
         Jrv3A66KFP2o9MlavdH3S2NS49LgPVmdN+8hT0luXh0nRwYIrpDVUiv/G++SH6+U49v8
         iZe6SO6QNtdzS92DnmWkUXLoaGQ4fJFDl1J7KGYYpOuyCEBMn0/M9EYVnCGdm3YewRjj
         BFiV9hJz78K6dc21Ajs6qfr1Fsgs27yZ/Th9uyRiz/9L54m7APbs7IQqNn8tnXy0GJyQ
         R7p0SgpfQk/iIQonZdu1PyOYqNlrR4vnTa94pf13XZ/VtWLnIfQQ/Yzq3fOpUjtS5qBj
         TSjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936550; x=1797541350;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vCd2XYaGP8Lolq3fJ9XPV9mO7yxbXfwHI9UjcN7nFQM=;
        b=2soyzdhl01eBe8FSTEjie/hIt02uwIcKX8Oa8YcvlaiqfkvO76V5qnsL87unzzb8OR
         +oZw1fRLKJ7oblGPWPze5/XrOE0FCv5UYRwNn1cOl5dTUV57ZKAt4z6bRnojBtcN81y3
         KpCoB8xqedKt61uwE/6pEICF7tiO6in4GPhtBtS9bFkqYIlWF55TPDbofkxYvvv3aGzK
         LzA1/JnvTb1XNsV/xmmbvRZPkMcPYUBJRlP01NGROv4KBlXIGMAXrUEBB5a7gtfBkY5s
         DmFOq5ULpFeTNkOSjNlouLlZFTqAp5Nd2dLTSqCp3MmVWVwWT5yfxJaOIYaktY5ssxVW
         6UTA==
X-Forwarded-Encrypted: i=1; AL+hErEUOHxsFCf0KGSvvNIPMAh88XcstVgT3e+wmhIamXxOjSylybCIudAjUXjSp/K1RUv4EjtaztZPsWIwWcqdkDI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YqtmVEibjcork4+8d/V6EUCPoOzHGw62nrWlADAru/Z9TNddt
	+zaSH2DwWvwSEYvRcK7bZ0HsqXup/Ys93oZue6W2dO/oCDDo/Z5rEc3HvaHmOLS8z/DSR9YNP+e
	h2h0F1ldMlu8qKfFeFMz8wxq1lF0X7pk=
X-Gm-Gg: AZFdTZfdZN2ZxvyVNlc8ULERtfYQa3dWSRUl+tJ4+hRN4hXsKowr2IM4rpjf8Bwapl+
	uDRF5fLKVfmKog/hfbPu9kGA7pw7EusHMaUTKetK5DrAOVlqa+vS8Q2ssnNFdhZry0wa+Ttr9vu
	Sdv/qewj1SV2z0aM3RYa45U4A+MV0tSKAa3ZfbmZTeJbqr6XEXHfP6o5SxNhQR2SwFFZyX0P8q/
	cgsm9YSuOw5apfMxOOSCgDQZwRQsnJbHLR3Azyx9YINIxE8WyR1cUxg0DK5R3laVfNjADZbUkIa
	qM0gZMAL9ZQERZW79u0FgfnkOK8l2cB+bnuG1D7LsAMmo+v+uw731UiZiFb/9aQR/z25cvwqzxy
	hO6AuhNm/7eXD0gQeDAmceKOkZQ3YbW+nqHdhCvpwEinQqYlVMpHrNKVLQPBFtw2s6LUM
X-Received: by 2002:a05:6808:2f10:b0:4cb:f21b:6f91 with SMTP id
 5614622812f47-57fc6279c93mr617143b6e.36.1796936550484; Thu, 10 Dec 2026
 13:02:30 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207212227.1207691-1-priya13swarn@gmail.com> <DNHBXRLEXBDC.2XMLGDQV5B32B@gmail.com>
In-Reply-To: <DNHBXRLEXBDC.2XMLGDQV5B32B@gmail.com>
From: Swarn Priya <priya13swarn@gmail.com>
Date: Thu, 10 Dec 2026 13:02:17 -0800
X-Gm-Features: Aa3M54rw0p_ua4F67rqjPmii8yKu-tfWgehRrdSwctiiqRCAB7Xs3QszzaMp7gE
Message-ID: <CALwH25S-iFDuk7Dm2wcCP+QRZgGfG9fQRypRL3u0gGmEsdx_kw@mail.gmail.com>
Subject: Re: [RFC PATCH bpf-next 0/4] bpf: Track 4-byte spills into the half
 of a slot closer to FP
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, john.fastabend@gmail.com, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks, Alexei. We=E2=80=99re developing BeePL, a typed language for writin=
g
eBPF programs and a formally verified compiler that preserves eBPF
properties till the bytecode. BeePL lowers to CompCert=E2=80=99s internal C
representation (a formally verified C compiler), and our CompCert eBPF
backend generates the BPF instructions. As part of our evaluation, we
generate well-typed BeePL programs and investigate cases where the
Linux verifier rejects the generated code.

I checked the register-allocation dump for the original bounded-loop
example. CompCert spilled the 32-bit loop counter and placed it next
to another 32-bit value. The eBPF backend emitted accesses at fp-36
and fp-40, which share an 8-byte verifier slot. When the verifier lost
track of the counter on reload, it reported the loop as infinite. In
our earlier test, moving just the counter to its own aligned slot made
the program pass verification. I=E2=80=99ll look at giving 32-bit register
spills their own 8-byte-aligned slots in our backend and measure the
stack cost.

I also checked the C-local case with Clang 23 and BPF GCC 14. Both
compilers placed two ordinary u32 locals in one 8-byte slot at -O0,
and did the same for volatile u32 locals at -O2. Those were source
locals, so that result is consistent with your point about LLVM=E2=80=99s
register spills.

For v2, I=E2=80=99ll drop patch 2 and use your narrow-fill diff in place of
patches 1, 3, and 4. I=E2=80=99ll include your Clang callback example in th=
e
commit message, run the verifier selftests and a before-and-after
comparison on bpf-corpus, and send v2 without the RFC tag.

Thanks,

Swarn


On Thu, Dec 10, 2026 at 12:19=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Mon, Dec 07, 2026 at 01:22 PM Swarn Priya <priya13swarn@gmail.com> wro=
te:
> > The verifier tracks a spill only at the start of an 8-byte stack slot.
> > A 4-byte store into the other half, closer to FP, makes that half
> > STACK_MISC, so the stored value is unknown when it is loaded back.
>
> You asked whether a slot can hold two spills:
> https://lore.kernel.org/bpf/CALwH25TAC0T-rkOJT=3DhgQQ6Vpds0qGTSe8dFx+-y5n=
Z78AG1Rw@mail.gmail.com/
> No. sizeof(struct bpf_stack_state) is 88 bytes today.
> It's 136 with a 2nd scalar and 168 with a 2nd bpf_reg_state.
> Every prog pays that for every slot in every state.
>
> What compile do you use?
> Can you fix it to give every spill its own 8-byte slot?
> That's what llvm does for register spills.
>
> > Compilers put two 32-bit variables in one slot: clang and gcc do so at
> > -O0 for plain C locals, and at -O2 for volatile ones. We
>
> The series doesn't fix the simplest such prog. clang -O2 emits:
>
>   volatile u32 a =3D 3;       *(u32 *)(r10 - 4) =3D 3
>   volatile u32 b =3D 4;       *(u32 *)(r10 - 8) =3D 4
>   return buf[a];            w1 =3D *(u32 *)(r10 - 4)
>
> r10 - 8 has no spill at the 1st store, so stack_low_half32() returns
> false. w1 is unknown and the prog is still rejected.
>
> > 1. Is the verification cost acceptable? veristat over the selftests
> >    (8049 programs), without (A) and with (B) the series:
>
> No.
> Pls use bpf-corpus from my github.
> It shows that 6165 programs change.
> The largest changes:
>
>   prog                                insns                    states
>   ----------------------------------  -----------------------  ------
>   scx lavd_select_cpu                  21587 -> 82892 (+284%)   +267%
>   kubearmor enforce_proc              112447 -> 84127  (-25%)    -25%
>   selftests tcp_custom_syncookie       12913 -> 21093  (+63%)    +85%
>   bad-bpf find_possible_addrs            696 ->  7426 (+967%)   +745%
>   scx lavd_enqueue                     20540 -> 16509  (-20%)    -25%
>   obi_packet_extender_validate_h2_tp    5850 ->  7400  (+26%)    +29%
>
> Thankfully no prog is rejected, but lavd 4x jump is too mcuh.
>
> > 2. Should the other half be tracked as well? A 4-byte store into the
>
> >    slower to verify. Is an equation over the low 32 bits of a slot
> >    something you would want? Likewise, a store into the half closer to
>
> No to both. A 4-byte spill has an equation today. Patch 2 loses it.
>
> The fills are worth fixing. They need no new state.
> Pls drop patch 2 and respin the rest as in my reply to patch 1.
>
> Drop RFC tag.
>
> pw-bot: cr
