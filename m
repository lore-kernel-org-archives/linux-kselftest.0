Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164318;
	b=JXi4dGjbfmyfDdIf7cyC3MMaRj713BUj8fzKjUEwsE9e0jwh0K2m3D8QEdXK8YDJk/uL
	 AKTOW77MpwuprJPy0riiWPO/6oRQx3v+DCWbObZdngDnqBBSflD2oZt43omOydBR5fjqA
	 x3BChS3aD8K3luGi5x+5atlyK53EydO9tYnSqqV2GasCJFy55z8IS1W5IiLDJYkj6tEfB
	 EKQkaBeTG8KBrV7OkbW8GyWukTGvr2k/mJULUmqUJTEAvZpr4Rz23qeNcM/icfS+OnRsG
	 ZLlCQ6Xi11BxW9dHit4ihkgVYxcVPVKoHQN06apk9PEqYLUe3l0XyT8t2u2e8RLB9hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164318;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=hsiGTiSAb9VyXoB0dASQQ/IENqoXKARMvvNNP9HJsLk=;
	b=Oke9FU6ToQMXAxKmkW/VV0yceLjs744GQvQqxEc/TTowhjTSrGRlJIc/8vHNXdDnrJcY
	 E97tQUHlx70GKYWb4mNAKXZKPfCRMcMLa1FWh2n0wPatPWOtxJ53vXsLmGVGZxfmPeFCQ
	 cs0D5MZ2CF/+84KNRZ0+KM1WhR5GwAEQSow/fG63w1mfous8ujRn61UDU7/43Xd/Kr75/
	 HZ/40eubXR0b/ksoeBkNwp/BqSlx2mptiVelsQltUBEIcoLlhVoMage4BVCcONt4WhdwF
	 Y3cn1sO6EYy96+8tTQKh2GxLtuTWY2+aDToasFVcIKDxG8Vtrk7vcy1cdoHckJz1EQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marliere.net;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=h897gsP6;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E128606A320
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 22:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E128606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=marliere.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=h897gsP6
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4adae3eb4d3so4797581fac.1
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 14:31:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164317; x=1796769117;
        h=in-reply-to:references:subject:from:to:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hsiGTiSAb9VyXoB0dASQQ/IENqoXKARMvvNNP9HJsLk=;
        b=2TXaVMPYXd2i37Izxf52M6SP2rIb8aiyqYzyR4s+Us6G/yWCdNO5XL1llB9m+3pXJR
         ePuFfgArlxD1BoMbs91biC6Je5mbDowgDNZLOwBxGZWZUtyZQDn+XwAJlU4JSaWiNj7t
         z5+lf/vUJ4oqGkgYSq6uVVKfrJiJaF3SLhRzar3h4baBdZbbFIRQ1UqEALYZU+NC9q8s
         e9E/B/Gr2KSuhp6JiZmscMy7oymW604TNKKFSXeI1FU7UkV3rwAEAU8QkvFsWJhlZbTM
         JyFzN6Bkqs7Z2OQ92eTMYhJQjQVPED7JIk8ycrTCyBO8zkt12db5ZlY8Q2dsLmni/JLy
         yIjw==
X-Gm-Message-State: APuU4Z/dTfjPHPl8yaIravL4zJJDWCU8e0nBCzo7LqKkv91U06I7gvdv
	3HAa+xugd4s0GAbVRvwhY1vFswDAfLI9yHuXEfwTthpCsr3wiKwQ28fI
X-Gm-Gg: AZFdTZftZby5WJvg23fKxfCVCpFXnoxdu7O69hmotK1reaPWkPEgaEo99EVi/9ocSQr
	7w9xYCgLu63GCXtee3dqBgfZquGhQsuYeE2YHE2x/XPCeHsONdLeqVk4+Vi6na8QSr1o9IH8BnN
	4uAz/PlILVAk0RMNbyLhsVh5/pAQGjHyBATlKuhrdpy4PxcDDk5NkPpXX2KjTfihpZWUqymlyOQ
	r08pGOgEEA/Tsr/j6Z8dVEkRK5NH9uT4g0a04Rb6EpALkQjjzKQoSxljo/O7LFeNVR5/DcSFR7q
	67tlYIWtVJ5bMAv8PBkwETRxIRFz61TxJP2Hdyo28dh46cP2e/w9ygnaZDwoWQogjhZXXeMgJ5z
	VwcTpzfekLDkhHq3saDuTl0Ue+chLcK9vYPtTdhHolF/7ECt0tVzGJtQTeyHmmKMaLeoNtxTz7y
	sPINUAsCarUIrqg0Jt0TvBFfGwvjEbRzOlaO0TdGyK4vAUgMkDMcX+FbhYig1HIVRyeZB/mjBSB
	L8eA14zIb9J8NzLmk87yxsWBbx75UpLWRamRMpSCW98IPMiIbZaDJy6VSqurhPtxPiXYe661/NV
	Go/Bt2WSwiA847nW5hY1U843RpWvm2p7uC3uXxHftVpGS7uKULAZemryF/Ij6lEQ1Eon9vKnIsA
	ICjrtP/+sVrL8AyGHq8hiZhuxRtLXpfu14F9XgMs6k95wJd8kD7ay
X-Received: by 2002:a05:6808:50a6:b0:4b9:e65b:8c2c with SMTP id 5614622812f47-57a09006951mr46430857b6e.26.1796164317204;
        Tue, 01 Dec 2026 14:31:57 -0800 (PST)
Received: from mail.marliere.net (137.65.66.34.bc.googleusercontent.com. [34.66.65.137])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc61659cb8sm35208331fac.17.2026.12.01.14.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:31:56 -0800 (PST)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0657A60C95;
	Tue, 01 Dec 2026 22:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marliere.net;
	s=dkim; t=1796164314;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=hsiGTiSAb9VyXoB0dASQQ/IENqoXKARMvvNNP9HJsLk=;
	b=h897gsP6UkhFj1xJCn0qpsGZgorH3L2eNo4F7hye8iuXfApkx8zY5SinTf/XIbF2Ztp4LP
	rfUIr0fNHKh+4BOuElXsYeW0NPifK9XjcuEYzyWM1G+R9Bjz59iTV9f6wLVHXwWCmCcYko
	2WdAlUqavLPtH7WMEUY9GOTX/zZOD84pvZ4KLBijCXmfsGWoR23JXeuXlmqk/0MxPkSQPK
	tguN8QfQ94CTJJVvpzTxiEVRmvvpkOLE3RtFqchc+nlfJl9U6rIAocXPN0UnsbCq7pWIzn
	w+8VryhhCsjFQLcrk9D0ZJu5ekNJQnwBc/d1xU6fGmsrrtqVgMqdybnNTOz2vw==
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 19:31:49 -0300
Message-Id: <DN9R3WLBPNIM.3L8LP9B4LJD4R@marliere.net>
Cc: <linux-kselftest@vger.kernel.org>, <linux-kernel@vger.kernel.org>
To: "Jori Koolstra (CIQ)" <jkoolstra@xs4all.nl>, "Shuah Khan"
 <shuah@kernel.org>, "David Ahern" <dsahern@kernel.org>, "David S. Miller"
 <davem@davemloft.net>, "Hangbin Liu" <hangbin.liu@linux.dev>,
 =?utf-8?b?UmljYXJkbyBCLiBNYXJsacOocmU=?= <ricardo@marliere.net>
From: =?utf-8?b?UmljYXJkbyBCLiBNYXJsacOocmU=?= <ricardo@marliere.net>
Subject: Re: [PATCH v2 0/2] selftests: add option to print the time spent
 per test
X-Mailer: aerc 0.22.0-54-g53c95c98ab7f
References: <20261120-kselftest-run-timer-v2-0-9802690a370b@xs4all.nl>
In-Reply-To: <20261120-kselftest-run-timer-v2-0-9802690a370b@xs4all.nl>
X-Last-TLS-Session-Version: TLSv1.3

On Fri Nov 20, 2026 at 8:25 AM -03, Jori Koolstra (CIQ) wrote:
> For CI/CD purposes it is useful to know how much time each selftest
> took to complete, for instance, to know which suites to run for a
> quick-fail diagnostic, or what percentage of tests you can expect to
> complete on a paricular --override-timeout value.
>
> Add a -T/--timed option to run_kselftest.sh. When it is set, run_one()
> prints a KTAP diagnostic line with the elapsed wall-clock time just
> before the result line of each test that is actually run, e.g.:
>
>       # selftests: timers: nanosleep
>       # time: 12.34s
>       ok 3 selftests: timers: nanosleep
>
> The other patch of runner.sh fixes a bug when using --netns in
> run_kselftest.sh.
>
> Signed-off-by: Jori Koolstra (CIQ) <jkoolstra@xs4all.nl>
> ---
> Changes in v2:
> - Dropped convention change from the series (as Shuah requested)
> - Link to v1: https://lore.kernel.org/r/20261118-kselftest-run-timer-v1-0=
-53a838b2d62b@xs4all.nl
>
> ---
> Jori Koolstra (CIQ) (2):
>       selftests: pass the timeout override to tests run in a netns
>       selftests: add option to print the time spent per test
>
>  tools/testing/selftests/kselftest/runner.sh | 21 +++++++++++++++++++++
>  tools/testing/selftests/run_kselftest.sh    |  8 ++++++++
>  2 files changed, 29 insertions(+)

For the series,

Reviewed-by: Ricardo B. Marli=C3=A8re (SUSE) <ricardo@marliere.net>

Thanks!


> ---
> base-commit: 65e4fd942f72a9dba0e4e257290c4fa1aa756854
> change-id: 20261117-kselftest-run-timer-df3ac531652e
>
> Best regards,


