Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798312451;
	b=yzFdlmhR4/xWBg7nL0z1qKUNqN9gB9H5NgcpGLsSStoGZFhrPkAvN8EMOFgCd2KytiXc
	 RqshTa5YyVjmDsTP8Hv3MMDbyuiO5uH/6IqFyDL/FvanGYDMRS0zAJfkleV0vAGvNooOK
	 w4ReMs717fUPEh1l/PwZKi3xgL0JbV9t7Px3vBZIkH5vMn3PA/RXZtjhLN1Luc+Ks5GkB
	 liNsEx7jCjswDud4ljCNIttZmbFMzMr1n+9+UZ8mvwFaLbW07fh9vIsS2f8Bg/SoCfr5d
	 wh6i3I9m7wHu9J9Rx18vL/AIhuIvnp8zkwEW1INds9YTvkaaRbrN6WAWbfqedF70kOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pKq0weN2bbGD2tsHdA6uu29ZxbeEwezZ+muUSJ5Y+OI=;
	b=tfV3I2eU83kaIaNri9jxjsV/Bv/tY018Y4xEazxb2s3EvSezJmom6P1yYl5TmhrwYGvt
	 8pDAkYY94xgGpeLt931/zKqsFbYDnbDHSKhK5bEHh8c79hhy5uEZHyQSZ+t0fv/U0Tn5A
	 naz6tvi8lBP1BWFUX/KKnfRpfma3ekU6GKJQCZvsse7DD4B+qhRUX+GqO5lu54Bx1lNef
	 0BuSuAnt6EeotFd0AvBAJParhM8sgT4l3ufHs0Ib7gxLkAkEDzs8DEKjryd3bmDQVg2bo
	 OA9WqGECJro5t51hBI7WYGgxqOHKVgZHb+5RAlnzQNuCwc9syPnOi80UvluScrz6zmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=VjWdWID3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD29606A320
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 19:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD29606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=VjWdWID3
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681ead3b7d8so3597355d50.3
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 11:14:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798312449; cv=none;
        d=google.com; s=arc-20260327;
        b=NtQwYlyP/COGklXl5aXCRNGQr3IzDesTDJPttt6k36yhvyG4ri3p5oKKGBedpDtzvL
         q1Aybw87RDkJT6rV/ygu6qtOzJreC+UihXJizKlVDYYZekUg28efUFARhT7oC/255CNy
         vIhV9y0D77QAlLP+pIyR4nNohYEMybmkhHA4zJuW3k60M/DJMGjUkJInJUNd62QH1N9Y
         8uNeYHPCOspLysskpg6NB1TzFGoNw/hqv1AXW35jl396PvM09ggxSYUmX+4Ou2PaseOs
         0wju5nATq05HYz2/iqWByKaAklZ7FmG6IJl/cJNEd9jpbllg6Btc6B7bO7RGwnYlXkC4
         XB3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pKq0weN2bbGD2tsHdA6uu29ZxbeEwezZ+muUSJ5Y+OI=;
        fh=SfRnm16Ga//K+JVUjNmxhnMoyBz93iMRcAEQxn6VtIA=;
        b=TnNUrF84hfAXeGFpO/66tbDDo+p2BupQbHkD6YsXA0FuOKwdCqeNL0a4HVo5VFwMc7
         PmfkBpusPpEBP4D60+OpKYf7DGyzpcP2DmC4o7Jh6Bw4X0UYRNTRFs+EhLY/wrV9EzOb
         RS3SvcIQslM9GwPDbO2n6E4Q+2itErdgiAplUGPGqwhd9hwIWpogZyOS5QHeKS2rLc+g
         EtxlPKaxnnNT7wifsIIx0xLrPU0MhMMqlk77wZW7eEKAbdbLg9kAaTpUiUg4Nd/Nt49Z
         RSnKn6j0yr9KnCGyIm8cVrE6tx6XnSFOkNHaP0qjMHqh6vKEj7KC9pCNh9IR/DyonMW7
         e7ag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798312449; x=1798917249; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pKq0weN2bbGD2tsHdA6uu29ZxbeEwezZ+muUSJ5Y+OI=;
        b=VjWdWID3fQKUwQnJIzMB6kZeMtv+jhfzbEyTGpvNY25PD+fsyBWhWiBWkJ6weEryBz
         HADKh9Z9Cm3cgZIKEQjqMw3qKCAnrYbCRFJo7y0Mp0868gwmZjPFaCqsB9PtkHqT/TsR
         gUoafwpZhEoxwy+9v4JDOqW2UPMYAqIfrPpf0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312449; x=1798917249;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pKq0weN2bbGD2tsHdA6uu29ZxbeEwezZ+muUSJ5Y+OI=;
        b=tkcdAPggWe1P6NShYTP8QAQxx4VAA+Ls5f5Xi+uTjEruRiTJ9Zs0vhRHcqBRCXqDZS
         Til4RGQjOS1Cdp30KBTInaeQLbRmLvXwhFTi2StVm+lnA9eIM7btgY8x4tIwClEeHrGZ
         kcmgFR8UOvD4p5GLvCd3mQ/b2jvTTgcT0qITpxyzIvllW5xG6CpEq7dUYbNgkTPnkbPe
         n5SnDrBcLRTlOWTZnHLNHpiCXppk46iCMICAgFOpvKVugfA+uRlnwCUceYjJeOzn1ldI
         4gGj0+k8ntyiVN7K8DNS2kd2PNfRUzZTTzHDr+NjP0/5ap60xzZRTAAJpGHFneeLQ6Q4
         Jceg==
X-Forwarded-Encrypted: i=1; AL+hErE9O1wL8vSY6/ynJW9685lHUZIYxMVf3uzsBzXIvcEQEnP1jNURjlGPBFmPXvCVFht1eddS7P42bFIblFsY1Uc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2YsBKlsfk0LoFO+rjEiPhBSpk6MWKKANNDU/ophxWSwQGAUVh
	heYGTveat7r4OTU0gCVk8lGPkI4d0sUX8K1+RZOzc4+nZTNkWm7YHHURlkJwAaUCLqpckF38ieo
	n0mZgJ5OkZ2MSOr0cxrRVnvB+qWtJLtrTVdYCZDsY
X-Gm-Gg: AZFdTZehL2d10tpU3SyKmNKyQS+hXUImMa1xFkZt7PRD6Vd6Mlmw8gC2MNFdn0VZ4uP
	6EKwnRLtg0DoJTna3d0yYk4dIufOh175gfwVjPlyVikNQ2/6VCeckWLvTbxjoXk9kEwMhg1EqxD
	brB5vFMOFAnW774ARJ+/D+fxVPLq3Lc53e757OeMdT5VfoyfRVURaTiqltK0yVgrhFYGZdhw1Rb
	H3oLZZDDb0PYHN7Ju+xKKb2iO2XdtzOJ6yweTjpgsErLPnXSKNKSaMAmpvK3TsAK3IUMOE1zRsx
	UBstF9MpTZ4716GuppRT5+qoDjNqw95wnYcbpvHWgRJdTVmV5T0rd1pr2ASgMo1qPZ5od9tVomP
	/tHAnkcW8aoPxhSI3yjzOmwVFNiVOLmdySPjRqwSlgx9cp9jiJGheE9bWK6Uv0qi7Po6CNVbEWg
	==
X-Received: by 2002:a05:690e:408c:b0:682:2cd0:7b83 with SMTP id
 956f58d0204a3-6822cd086b4mr2031711d50.133.1798312449174; Sat, 26 Dec 2026
 11:14:09 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_DFF54D075A84892BDDBEEF67AA16AD4E680A@qq.com> <tencent_A2C759C88A03DCDEEED7A82AAC5E69794E0A@qq.com>
In-Reply-To: <tencent_A2C759C88A03DCDEEED7A82AAC5E69794E0A@qq.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Sat, 26 Dec 2026 16:13:57 -0300
X-Gm-Features: Aa3M54ocAYdf6EB_eKiYwOrjMeGTsLfQ2vecDrxkm9PrKon8Vu_1NT1WrwW0CB8
Message-ID: <CA+NMeC9OD9XDSc+7p+ipYiVomom-PpJNfseHhOooQr_sbnr7bQ@mail.gmail.com>
Subject: Re: [PATCH net v2 2/2] selftests: tc-testing: add qfq reentrant
 qlen_notify tests
To: pikaball <pikaball@foxmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jeremy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 10:33=E2=80=AFAM pikaball <pikaball@foxmail.com> wr=
ote:
>
> Add two tdc regression tests (7e31 and 7e32) to qfq.json covering
> synchronous reentrant qfq_qlen_notify() triggered when a child qdisc
> (netem delay feeding a zero-limit pfifo) drops its last packet during
> qfq_peek_skb():
>
> - 7e31: one remaining active aggregate (triggers NULL pointer
>   dereference in qfq_dequeue() on unpatched kernels).
> - 7e32: multiple remaining active aggregates (strands an unlinked
>   aggregate and triggers a LIST_POISON2 GPF in qfq_deactivate_agg()
>   when deleting the stranded class's child qdisc on unpatched kernels).
>
> Verified in QEMU (KASAN + CONFIG_DEBUG_NET) with tdc.py: both cases
> reproduce their respective panics before patch 1/2 and pass alongside
> the existing non-scapy qfq.json tests after patch 1/2.
>
> Signed-off-by: pikaball <pikaball@foxmail.com>

Reviewed-by: Victor Nogueira <victor@mojatatu.com>
