Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797264021;
	b=wOntPpFqUH6i9H681NvMJX5y3pWjX++fOrNVneCEYsihBv2ncnfa5+k2X9jM0ynx9+92
	 6tT5fLLWxtr1lwWVkzgGrJ4WerjH3h7aCcx0pYCJZ59J7QAcK/N45Jw+8roU3nPwCtyH+
	 pu0pjKSFKwbkT6aOUjcW9kNKMp6NLsWhpQozUpxK6z+kkcnRv+mY/BVT2whu1DJ0LP51b
	 PyBzAJCMRUCAGpDNegfRKRGH/JcAHn59p+7oBXRBOKIWJhOP9pgpJ4TNbbbOmrrFMDKte
	 24vONNH3ySNqiu9PENRPLdFtHdZ7dWAKXNL3QaZ/bcuBYsdks+LOyadxitxCX1JT6Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5Mlo+UB9HqXdMQXyham/jAFdrgddT75kz1mq9P2ZxVg=;
	b=HzZQlLv/xloSJBWHK2MkOO/yJfHLzKjRo1VKGEjGVtTqZmcU+rJLlZw9zcqxcwP1OBJw
	 1UZTP7NgyeoYpcRGllSStU3Tq7pqHDZ/pIV371yCSHjB2Rc6F7iZ5vmFW0t220Pn7tIvX
	 5wDfPYYC9Ic96kYIzhg/EqRg3vXWhARB9Stra2pXNVAsqWzndGm/UBiMduHTB1MUfOrkG
	 oU0qsDnLSg1ukn7bugh25G+JOK/86vHIL7JIFhq5y9ErUO6N0IObogZgoEEPlFyWFJybJ
	 umUcWLIWI+RIHdzf3X1AGn4c3C/40rBku5s6UiM5n4xLUoyZ/2yCx+Jm5RVWi733H0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=phYrFRpQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E11606A329
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 16:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E11606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=phYrFRpQ
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-679aeeddc6bso3241737d50.2
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 08:00:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797264020; cv=none;
        d=google.com; s=arc-20260327;
        b=Xj/AlLm6q6bth6ea7xH5P74jegO1OEQSc/pLxlYcc0VMUv79MzWqUvL5EL4/dmzpT8
         a6OpqoF886RajFBeRhk7zTskDTuWzdszYtH4INGfAVTNOlbvhzC8MlFlK9aSPUjkvPkz
         b59Pe1dXieXxBh4KVTav1a0sFU8nG7v2MBulQmR4Y5Qw4SXZjBijW5Gg+O6EJR22zRQo
         COeqALAbWrkthiOgTXuU8VAtQeMUI9bGQTMlgTbaivuj73B9af7W98rIsdqj6obRxaAG
         fa9kbd2pUR+aun+OI9777T7jQnn1G7KU4D6A2B+gKtIeZb17W4DJGeja3A9Zrn/9GKze
         wwEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5Mlo+UB9HqXdMQXyham/jAFdrgddT75kz1mq9P2ZxVg=;
        fh=lMN5n3fLqD1PlcED2ubSQ9XnR5ZtYjQXrczLmtDWbGU=;
        b=FFY5M1fYlu7MJ5mzB8wz95IiAf16VKL2WEPssmSDmdEdSsSFhOcJnPGEE0DQI/mhNo
         00A5NwvIr+iv0bPi/WlpbNsbZzy6408pJJ9yu4LDaI7Kysz8kZuPZUnLer8SiaJiR6Av
         TZGnZX3L5KbRSnaqgUGjMhL4ig0r5Pslv0B+YjvhNrq2FXIZ+mmh0imEeBpOO3WvuHGe
         9jBHG55/ymGl/zZZQGyWYBYpXALiBEwlBCl1WpNIm5QONUDU8cIyDoBb2LdqZ5+t0QXM
         iE640dqByIbWihBhwMbZuPpy+CL1+imwFiWFf10HlHqwOKiensxU8IcaP56gVaL5hMpE
         T3ZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797264020; x=1797868820; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5Mlo+UB9HqXdMQXyham/jAFdrgddT75kz1mq9P2ZxVg=;
        b=phYrFRpQY6cNyl7dcFdoYmx52t2YxhPpJ2tV2FI0jKk2bZZJezb0+EYHqWdgU05bXA
         ZFt19SQ7JwO4hCY0EoawJJgNPjfyH/8ynhk2vfnIQMX6huT2/Jx2YdjCZgLEmEChJuUu
         uJnQIt8224Qy9L7p44+oRkj23wu4vGnJuYxMQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264020; x=1797868820;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Mlo+UB9HqXdMQXyham/jAFdrgddT75kz1mq9P2ZxVg=;
        b=fOAoDQEcTotAUZzT6FPgfzKxagplmvcMPL+bAcceY3o1nytZIFsQlg6Sr86Zxs+Iqv
         gVGkH+iqGVPLKptxUGbtJP6MIKPMiLF5t9XghQwfI/IaL8xbLUEEcPH678mllJq/1nZO
         DUrLEad497VOIN78eXJkhuj/sZMossAk96d3AKKqwnErDJZfm1nCg34EcoKdupOsHed7
         ar9xPsn91+QghBCA3jvPZvkPTBnhDSIGJdW7FAK5MpR1B1Z/JULIMKLZUshoF45KtSpe
         x+sfUNxG2CyOPjSCacdFipecE1OL7Esj42Auxf2NOFDrIhJT9XYHgCeb/Ex2KuI+WlP0
         MwPQ==
X-Forwarded-Encrypted: i=1; AL+hErHBOoFpvaPK4+Zzc7GWzafXTDXwMfEzDEin+m4Le1M6atZbc8CAM3vnAPr+rDsCe3apflm6WoIEfekqcIuIFz8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGac7EPRhEkYkDsC3YH7wb9qSLyShV0QIWVPtRT0XmziDAQNXt3
	Ak88FDQ3rziF4ser4RIf2ysw9POgGVOdbcQ1fFnZYau4xFWfG9dL1QS3GWvZjTXLVziAfNPlEc1
	78EU2/PaYDEbmbpr/M429DiwZLDCf3wv5lkxOLvhi
X-Gm-Gg: AZFdTZds0CLMT4nUnX/e1DwbGVIvNCh9oPAtZzLvqsSFgmrukY8Zi2T7hpzhLhtmNMW
	2WAKe9LlVU6bmn9H5Mw/8W8iPIZlCkarG/oqy+jl1VDCIwl/Z9yoAEO6NHAGhtv2CZis/3iwNDf
	fUmDZUsfjHgs8+eV5D5IsFqTYsBpJq7Q54BmV7wF5KgZpkcUUOVdGPoh/AwsvkGwwu2YmPXsyAJ
	fzE78sKLgFm4xvjns6+wkAYLffw0BmkFideAfHGLtfq0/9Xg1RB0sdQCb6Ocmwj6ljaWORgUYjW
	J4rQr/SwQrUDqcHzBmU07qUNTqx3QrB/np7dMqrmVW+e6CRieX1BHfD2hx8MsbhUxPZOfcrC6LP
	r2R6Cn0Z2dxQZUg1rgMsJOjzH27suVAt60jzeYeFt+XKvMnd6wF+EmmBzCSsGl4TqzbzIBkGWxZ
	h6acSupAbBfI9AeLBfNcY=
X-Received: by 2002:a05:690e:4105:b0:67a:8627:afb5 with SMTP id
 956f58d0204a3-68067e08934mr2731036d50.62.1797264019392; Mon, 14 Dec 2026
 08:00:19 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-TIAE.v3.r0.20261109173518@mojatatu.com> <QDISC-TIAE.v3.r0.20261109173518-2@mojatatu.com>
 <CAL4Wiir0Gev+Uh6+S9oMkKnb6Keq=84PZWj81zTEySbv0zqOvQ@mail.gmail.com>
In-Reply-To: <CAL4Wiir0Gev+Uh6+S9oMkKnb6Keq=84PZWj81zTEySbv0zqOvQ@mail.gmail.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Mon, 14 Dec 2026 13:00:08 -0300
X-Gm-Features: Aa3M54pmFF3inJ8X5RYXZBdUrv69ylr4KxmfrF1Mh3fnfpUrTSyJVqGFe6kBdPw
Message-ID: <CA+NMeC80PF_-Usd0tsm0_=B+N5fe+YYQ3VNed6K3yubiVvJ2QQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 2/3] net/sched: fq, fq_codel, fq_pie: skip
 empty rounds in the deficit-refill dequeue loop
To: Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, Jiri Pirko <jiri@resnulli.us>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Jamal Hadi Salim <jhs@mojatatu.com>, 
	sashiko-bot <sashiko-bot@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 10, 2026 at 3:26=E2=80=AFPM Eric Dumazet <edumazet@kernel.org> =
wrote:
>
> Le mar. 10 nov. 2026 =C3=A0 15:30, Victor Nogueira <victor@mojatatu.com> =
a =C3=A9crit :
> >
> > The issue: fq, fq_codel and fq_pie refill the head flow one quantum per
> > iteration until it has credit. With a size table that inflates the pack=
et
> > length to 1 MiB and a quantum of 256 that is ~4096 iterations per packe=
t,
> > so a dequeue over N flows can spin N * 4096 times under the qdisc lock
> > with BH disabled.
>
> I am quite worried by the complexity this series adds to six dequeue path=
s,
> for a problem that needs a pretty unusual size table to show up.
>
> I do not think the round tracking (first/scanned) is needed.
>
> As long as no flow can be served, a round gives one quantum to every flow
> and leaves the list in the same order. So the number of rounds needed
> before the first flow can be served can be computed from the current head=
,
> at any time, and added to all flows in one pass. There is no need to know
> where the round started, nor to fix up 'first' in the throttle, drop and
> detach paths.
>
> Empty flows do not need to be removed in the bulk pass either: give them
> the credit they would have had when detached, and let the normal path
> detach them on their next visit. For fq_codel, this also keeps the reset
> of the CoDel vars done by codel_dequeue(), which was one of the v2 issues=
.
>
> To bound the cost of the scans, a dequeue-local refill counter is enough:
> scan after a few refills, then allow the next scan only after as many
> refills as flows scanned. The scan stops at the first flow with credit,
> so normal setups only look at a couple of flows.
>
> Something like the following for fq. It adds a helper and a few lines
> where the head flow is refilled, and does not touch the other paths.
> All flows share the same quantum, so the scan needs a single divide,
> plus one per empty flow about to be detached.
>
> With a setup close to yours (8192 flows, stab overhead 1MB, quantum 256,
> fq under tbf), the longest fq_dequeue() goes from 8.4 ms to 19 us, and
> the total time spent in fq_dequeue() during the drain goes from 138 ms
> to 3.4 ms. The dequeue order captured with tcpdump on four mixed loads
> is the same before and after.
>
> The same helper shape should work for fq_codel, fq_pie, drr and sfq.
> For DRR, a class whose child returns NULL from peek() can simply abort
> the scan, as the main loop already handles that case.
>
> ETS has at most 16 bands, I would leave it alone.
>
> Also please, one patch per qdisc.

Hi Eric,

Sorry for the delay and thank you for the review.
I just sent a new version of this series applying your suggestions.

cheers,
Victor
