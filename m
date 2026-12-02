Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796240113;
	b=P024pI5gexhiN/uwaM6NawFImLuKF//enOQN9xESM1rkji0rte+Av/XbOAfUkaEcBlqa
	 SxlpTdlwiNUcDZbO0vPh2Tab4qczHPyDCZDm0FLtOO/6bXrN94EAnq8CHmw3198M8xnh1
	 G8MgnRli3Qe3o2pSKVKJI0ApkUFOrVRl/eOeJIY3iRaS7QymltN7B2ZNhEBLb9lrnH0/f
	 DkTFU6f9nH2ifWk27Wy/Pi719OtxvuRAKL0I2NteF0m4godqzGOwaG9+Eg9T5SYFJDsOF
	 HRBbs25dvznIkYdobeetxQK+XT7xRLnA/m3bcexHPkdXCdwkazt2FLYMs9P6LsXwpgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240113;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=Iz/LSf0foF/yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=;
	b=ptIqRDYlxl5RBQpUHajRlpqMNYp2OlAuAK/uoTVa4YJ2cwTmMe15at56MdtuU+kBnxlZ
	 nhPHtfb+uhafxxTRiGcxLKc41vSP3m31oNZSbqzKYk8s6d0QzcLaqHt8zJPNb/VYEJe5v
	 iu48/8WaXnByTaGphmoYJoEOe9nJT8m9r4itt3d7QHPLZ9R2vjH2Mq2edZ4cL9mbwGkhM
	 prtxzu5FDipZORyDDzXS4xo88zDalGLZAEsAIzg7VINNsfi5qSCFYp+ocU0Zajj8KQEkA
	 fDnueZUFde/oOXty1VYCzB9+S0M0qhaMLKKAQwsMLgs7eRBaaSGOCEAi7Tg5QXE1xCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VoiJ4DgV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC4B606A32C
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 19:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC4B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=VoiJ4DgV
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ItesG2930469
	for <linux-kselftest@vger.kernel.org>; Wed, 2 Dec 2026 11:35:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=Iz/LSf0foF/
	yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=; b=VoiJ4DgVV4C8D8F5pCLWS21FOtB
	e3XuQ/6ikYeiYtZ31zqnCKYOjmkjZokM/QCvy7pWWS6wgTnpl3DC+TM9BOGVZpV3
	L08fPSpReW+ky3trbMVI0pbOzY5P/8zHneBEe09uyNUUFcuhU5tgN1PliEJShkwk
	gVU7WnvkCKmrjxuGfkfzzUxgMlSzX1euqxZ4WYoAy+pohIS3oIwNSXZY9m0bnlUv
	ZbHUa0adVBe3jFLdzS9be8qMzjkvqqBujLapLekI0s/cDPv5zbyV6ntkhcSDEG+9
	zkkAHnUqNzXEflG8bycpKtgzYrXCEzZqbDVckYeS2RhrIbuQPkR1ZAoXOHA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja3801psj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 11:35:11 -0800 (PST)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so10489590a91.2
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 11:35:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796240111; cv=none;
        d=google.com; s=arc-20260327;
        b=rmwh38LvtOOvmyHwzhGKFSEApWv/KOtmHpxdDEtenKohtV5vcyqlCTA2i8nF+WJOQy
         6LNDq4ILKnpIC0Zuv38QPIgsT6hs+hBPCEXRx7h9bw4OEhDUzUNZHFTNQIMODdWVEijY
         VbPPvg4hLzpdZwzHsxlGwziTe7MXQqnhPGYl1uGemXqhP9GBV61zQcCr8uMnlUoxiy2x
         lVWZ2PYqtivJo8Me6K2UsnA2t12VDumT8xCaZR63kn7Ffb9MNcqjuQrIUpc0EkruFo2+
         EKUSpYOx83kzRzcVfGG0wGGVyZUBUC01aFVf0mVngQOgIdWgiblMOsNDVw/KYg7ARjMu
         f3bQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=Iz/LSf0foF/yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=;
        fh=0arTgWaZIp1IYuac6DR6hXPqcEpXDv15+N+4VzRikww=;
        b=iybjs8jFcPrQz4D+mXJBJK/15SsIOVzq0WeaIIJA2gTEoIi0f8H2K9F26CnrNmtKiV
         QNYDspQuMqdvBQb3nNJ3au1CuyvDQRrGzVgrb6sq9I1yw72OqCYUbRe3aiVnf+pIL6Ec
         m9qdaaWkz8B6n9mVEAMPXnGi1ZCPPAWUgbIvsAkssKKqo69BjkUlZipODkBrVqgxgWPM
         7K72l+g2ONPi0RZDQESjoJsTBNgzbBnC2dfd70bc0sK56+s0fvOB6c11XQTQp2Hp9O9t
         d2HoPErcuG1H8IgIvGLJP/KJ/El5JvpnSMHoOJVd4Szo3LJ84V/EHGjqMQpOGPbhoWsf
         AHJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240111; x=1796844911;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Iz/LSf0foF/yjl+blJAMIblNHKp3AqfiAWNlZizwm7I=;
        b=gUTM4u9me13wE8ACOPX2iV8Rn0ic4peejTX26FzJavyxrMFj/kBXgijkTcpcW8LrJV
         oqt3soNNLoJlMR1MJMotv+q7+Ls9pOj+CBRyaTK9SOeVIk8LVcGlLkh0KFAhiB+sLff3
         IIIz/fKLlPDsl7pY/KrfgCOPmj2S7X2NCRFpekG76/5jMc6iym9InM2t2+ycYlihcttf
         JCPy+/YcsMLMSxxjo1SixZ7IABkZmWZG1lXjvY9E8DusMsxcJcABSMVo/GGdjv2Hy/Yo
         bDMreLcIwE4zg1z6bjPlmeIbBHGwlq1lPM1OYgn0Z7+r7gfMspQJy0bG4sH+uADyckdp
         Y44g==
X-Forwarded-Encrypted: i=1; AL+hErFJyNJ2KbsCrowFjyOjGAmGN0eVGHFq0miJgHrmr9bcK5A85mekHEE/PHBycSQLrwLrRNisUF5W+aViet/dMf4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AUiGqsl69fF8LsOyBM797dDphVsbrYZXZMXpVGY7OgApTngbv
	6/tTJL7r04aLLko0+ZuYzEJmcxkcX75YoeFVy4eIQ0KdQJQIgi/JTDB1VlFaLIt2RByicj/rrUP
	2/Kx4YAJSUDAkQ/I1QjBgBUREPouThAjVJntXMPhrBMnGff9Lymy6TlFdvjBvP2CrIK555YaWAJ
	MoZC7IbrJ3jpbVBkb/lWL6ux1+KMNH18Qx91mKq5Q7/0o=
X-Gm-Gg: AZFdTZc9I6FgpOSrX77ue8pux1tqH3CKz5jzvnxyx80uZ/cxbsAud4DjTaL5gdBfNPX
	AM0mKtpTmL077xUBQ4T4vOasu8vvHEpwFHuoJOft8mdZb0/pV/HBiSqdC5ehEb0ahGfNwTEQ7Ma
	Vy6+DOcBXrS7RpwxfnBfr8rZfFDw38jpPgkUKxO8BaSwc8V+jLDzwQDMk46dAfUiVpNg9E9fBKE
	yM1Og24fFRgZeqNloh8KyaldxHS7UwH
X-Received: by 2002:a17:90b:58ef:b0:3b5:532a:eef0 with SMTP id 98e67ed59e1d1-3b5532aefe8mr16463512a91.59.1796240110408;
        Wed, 02 Dec 2026 11:35:10 -0800 (PST)
X-Received: by 2002:a17:90b:58ef:b0:3b5:532a:eef0 with SMTP id
 98e67ed59e1d1-3b5532aefe8mr16463469a91.59.1796240109851; Wed, 02 Dec 2026
 11:35:09 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <290defad-73c4-48e7-992f-2f34e9520bd9@kernel.org>
In-Reply-To: <290defad-73c4-48e7-992f-2f34e9520bd9@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 11:34:58 -0800
X-Gm-Features: Aa3M54rd0AhZmIWpxdcIU-fmniBzoAc4OMCUjovqE5NinORmQzO6sxx8n4qEIwU
Message-ID: <CADh2yMwjRdyiJ=EWVa8ayq7bWi2Kij0qVM607S8ur9D9a6TVZA@mail.gmail.com>
Subject: Re: [PATCH net-next v3 00/12] psp: introduce socket-less associations
To: Matthieu Baerts <matttbe@kernel.org>
Cc: Alexandre Cassen <acassen@corp.free.fr>, netdev@vger.kernel.org,
        "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni <pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
        =?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-ORIG-GUID: gh20z3uMeJy4qwUjjbcpc-fL51zo_IE6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NyBTYWx0ZWRfX5Sh7Pm9bd1vm
 K6oXt3dBtftDoLq61LSOKy4WyXv6TfL6RwTBYCmv281lWZMKg7TTkKAFC00PPheoKoIXK1/SAuI
 3hx9el1r80r1GNWqe4MXrVBBSIZObi7Et6/0bQLxjF6gE//tQ+h6NFPIf3DmqgwebTz+XqM+n/O
 ojHMJZUXXoEQhvA8qS+eI2xliATdNdHx0SymmPpNt6dJci+kb9cFt7A5YzKdweqZXDOR3gBqb2+
 qO1XnSAZIqoIQtL8kDtL/uOfzwtpU5uXthBh0ErKp4xYBr+d99K1itfpNYKcy8VukRSJFCYU/qS
 lBCMFmMHh6XS3QMiZwII3W0Z0vRF3nBXxinm6uuBVCKDyu355ancxDPFAonxczJu8m2sWsnhurJ
 wja4rRbu19TX+S/BpuSgEaJfvv5o9CzqcY5/sWzuKJMjWW+WJUtRUpARj2DluRitqblv55fyH/M
 FFoXYa15H+KJF8ldxBQ==
X-Proofpoint-GUID: gh20z3uMeJy4qwUjjbcpc-fL51zo_IE6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NyBTYWx0ZWRfX1xiMZdNDhB/m
 y0u6YCx2xvf8wCT7o1eVqWDkLoB6twY4gCCU5K25mTru7qtW/G/0RNHXQ+Kx03SvMLGL9zyi0tX
 1lgUEN1elYeGRSh5dU1hb/xfElUakC8=
X-Authority-Analysis: v=2.4 cv=ELWTQFZC c=1 sm=1 tr=0 ts=6b1072ef cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22
 a=VwQbUJbxAAAA:8 a=p1wUJ0lWaTvTWQNEsT8A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01

> FYI, this series is conflicting with the one from Alexandre:
>
> https://lore.kernel.org/netdev/20261122213200.3207385-1-acassen@corp.free.fr/
>
> Especially in include/uapi/linux/pkt_cls.h.
>
> It would be good if you could sync to avoid such conflicts: for the
> moment, the CI cannot validate both series at the same time. The same
> conflict is visible in the IPRoute2 patches.

Thanks for the heads-up. I've applied both, and the two series are
compatible, and can be applied in either order. All of the conflicts
are additive.

Is there some kind of change I can make, that allows both to be
exercised in CI? I don't think so, but please let me know if so.

> Before sending a new version, please ping me to know what to put in
> place there.

Will do. There will be a v4 of this series in the next couple of days.

-Todd
