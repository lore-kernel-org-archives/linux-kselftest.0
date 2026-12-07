Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796684199;
	b=QM05sQTLnX66VEIBBGML5BbtcLo/mEqV4Olp2tDvGgBYbxToAmRJtPOtW+p+XiTP59Sn
	 5jfCPppn6h4CnEfDUZ4fbvdSsnts6vRAUPX2oafABYZZQ/Wl/qsbH4SbC05SeYQqMbAL6
	 QQh1S6jNZAw9V8ZKswGfGbbPNGWs1JrZpt5RWZvbCYEF3w3vFJVUMe7mDYtvLbepabiF2
	 sWxrHQj4FkUlsjbvD1jI3ibsBA8A8mnqTVPAXrLLHOAwxmR2f5M9cRmjzNOWL1FVelSRQ
	 2jwb4mDvTB0bPk/v0Or8TfLeS/7MtNo5SrcAzcQ/TJ2HQ07MNVk+/G+9Na/O7pxz5nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=MyG7dbpLYLAgXvMv9uxDhsj+6qFDHHJnijqj6zN0n/8=;
	b=Mjlk3l/hkWtI3mQF6baBlZ3unGcuVufksa5xg67pG5JJ9kvdqzlw5oQdpEiSKEeZh1Lp
	 lt6VLZQJyRv89Lbm9Qfz9NIpgCXwDFefVT0jjtwuBAkv3TkShKTfwyf3yJv4LkwqOiv8B
	 dAhsd722bYOo6xDREEg+Ge5WfOT9jjRQOBlylTomp6BSPM6NzdHQ3JJZQ2YCp1Yh0vEtO
	 Ygm7GMfe7QWXy899sPmkh/OF05CWKi4hRB8wwtKYmPNxjA5RTc/YXsuQ9TqCLWSRLeMth
	 SrRy7/j9r8UOoNgwg5yvqnr/A9oOOI4ErRo4OVsEFfISzNxBarUnuE8+sYQ30HcjaAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=SjFCX9jZ;
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F3A606A33B
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 22:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F3A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=SjFCX9jZ
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVnnA664577
	for <linux-kselftest@vger.kernel.org>; Mon, 7 Dec 2026 14:56:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=MyG7dbpLYLAgXvMv9uxDhsj+6qFDHHJnijqj6
	zN0n/8=; b=SjFCX9jZ2P/i/s08BSz7J2dw3y8T4UMDmWVOqf9YHF6UHv2V/yyxe
	i8gsVadm/7IGDSEnyyWQErCUtk1+0boVUbzgO6JD5QGigc2x4QbR0Ik5URhwcL1a
	GF+T6325QczccG3JTMI8M8uCeRn+qVbNE4oPAltNyiz4M4Y9Z54nTfgQcWggLhpt
	kd2X4OjcbayDm5m+TPjlAHqQEnmA35kL6fyh5G4cI8ygannkWTphrKWDME8jq8pL
	6aduhkiWmiZhczkIOwFLPlXXN630jq64UcC6rUO1rOgwTIjmi+fYmgXuaojQo0IA
	oiUobTpsdsSw9G4wilEshWv7SQ0LBuCug==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jch0fdfy3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 14:56:37 -0800 (PST)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b60129a46eso4008064b3a.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 14:56:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684197; cv=none;
        d=google.com; s=arc-20260327;
        b=EqOBgGbsBZ2ysMDrvrEtAz02CqcdT2iuOgMgRF1LBnTfYxCKSBGH5peJhYV8hcKkuv
         F7yQb6mN39xT1hOdRoavWhVuBz7k453qGMVz4NEiJ4efueohJ7DTM/75koSWLt8lO4Pv
         c0N+yHy24xzWcA8PsyHs2Op546Mh2f/r0XcvccKzl2JJGIp6GQEd89ysUBZCtDKlqP9Q
         9Hj3ukOGPUW1M3Tme+5irSWXvbfwTUJKdNJjCPE6C6z0rKz+Y9G37GRrMIU99it3Qe2i
         pbGD8kU6T8g0etRFec7lFXhxRrS6pAjHncLrf3GfZszpeR39agQiqPsY/vUcqVXXTmta
         TGQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=9NvajS3mzrYj5r45ZJHwQ6W6xVglbtZntqFXOjteU9U=;
        fh=qRqOf3THn15H01/wM7sVBPTkmrOpVwkKvctiuhIzTbg=;
        b=SiT9xohDjAiQDVncEVPLUY7gaDTE19S9W8nsIZq+2AqFKqMXqSebi5OvVuPIkrQde8
         eqQJRALhuZP3ubY1sRwJ1UmqE1AxpwE8WBYzJN92TbVhb/zrx/INFMyTSJ0VKTgLk9HR
         5+zZG9v6lEXPpnV4/zVN+V3tR5Kq46rHO7KSIca/VQHEa+Kb2BvmiFA2BFTNMcCd+j8R
         JoUgnnti4XFOfskoAZBCqSdjoT65PZ5Yna4k4QqnuXGVPb5oY6lV3lIDwif4DyCcFN0z
         MiremFzh7Mu1/owA8dZWQJyc96AJmauP2bnalUihwhMb1GdySTwXLe6AJ+ph5oAJIXmQ
         PKWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684197; x=1797288997;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9NvajS3mzrYj5r45ZJHwQ6W6xVglbtZntqFXOjteU9U=;
        b=DXuj2gxBUHe82j9NWrxeDRIFkLyJyhRlzJRBh6NOGDpE/PHF6SJzV4hrGPJE3VSBt3
         eSJWkC36XcC9LLfTqaNwFqfB+6eahgby2qWOfUkQSbvkseDvNE42Iy11XhDbfpgcDkFj
         m1UpEqEzJjJ+2LwbXXc5EU2poDfj3CZlQFjsIQxNsEGVqTtBsUDJHaskKLw2jSuMsBvf
         90HbMrRJfryC33VwAjX1wQcD5Z+h7SfTcufNGEVaY7uizi3iPRhCfHDYuwv4HIKNebS4
         lwEUTJ7EUl+y1U5uDgxaXkdWE3VCtmp4j5HgwADfKTc78nsH6kA/fZrwx6RKCAWc5TL8
         AX8g==
X-Forwarded-Encrypted: i=1; AL+hErEUTZh6jh23hGVjWbWlXXpwGt0da7KDdtS3Nl6Z7uk1b0/RmBhQQf3YGzzjS3gq3oLpYdy3StBSBc6/x9lJTTA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4p2AbC2TIBDLZ5pnmCf8mVDaSsjnYuGCiGMsSZfFfDvD9kcbH
	KPlsSHLOopOwOAIdW+VC44JXARxKG+Lr0ce/c0hTv46fR0PwlkUcuCpsdZGcAavWCkf/4tWsrqG
	m/LzfRFoWjy4cZHyxtg37wTnt4BqbsfYeW86T5JPKYreUypYGiy4pCbXMUOzupdfVDXbeKHEqcl
	TUaJtnOaFBHRKBxruUaDJdu6yRbSLUueEPB546g9pdlDM=
X-Gm-Gg: AZFdTZfbupORsdU1YwPO13BQp+vc2WsyQ8lJF9Rjp7Am5cFHpRb6UOqahjyai7QiNHA
	u4jHrN23zi2ibCWtaYaS3ifSjAsWiBXmv8WwFc7JSbfYNh9T5iaPC3/8MtFPy8VuQcYSgoZ+m4c
	yORGHjqndhE/rU0AAqW9h4W5JoflTPnJBHMt+0tN4rCwXmc38ycBvppz8Am3UqbwFdIfDBHBOMu
	BzBXacanBvX/DpfL89/bGQQjgDx5ELGLh2R95qPfdrhF0jPrZo=
X-Received: by 2002:a17:902:f641:b0:2ef:dbee:373e with SMTP id d9443c01a7336-2f1b9e6802fmr109070055ad.6.1796684196699;
        Mon, 07 Dec 2026 14:56:36 -0800 (PST)
X-Received: by 2002:a17:902:f641:b0:2ef:dbee:373e with SMTP id
 d9443c01a7336-2f1b9e6802fmr109069865ad.6.1796684196292; Mon, 07 Dec 2026
 14:56:36 -0800 (PST)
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
 <CADh2yMwjRdyiJ=EWVa8ayq7bWi2Kij0qVM607S8ur9D9a6TVZA@mail.gmail.com>
 <ec7fb901-625d-41b2-a80c-94e733d4e739@kernel.org> <5a9668b2-2405-4215-a6b3-057b4cd7f9e2@corp.free.fr>
 <3f3aa6ef-60da-4320-ac05-305311fd6dd4@kernel.org>
In-Reply-To: <3f3aa6ef-60da-4320-ac05-305311fd6dd4@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:56:25 -0800
X-Gm-Features: Aa3M54qv8aplSWCNPNLZES5mfAlqe7aIWlzsMpXNJMaYc84lTQ0As3qqcAuZNzU
Message-ID: <CADh2yMzRhwenKYCZKbV3gowpBj_aoFgFnNc1Dm4QwkSPJ59zCQ@mail.gmail.com>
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
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=MtjHeGae c=1 sm=1 tr=0 ts=6b1739a5 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22
 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8 a=-InJXcIRDh0R8VYYLBoA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4MSBTYWx0ZWRfX82+19wA2ece9
 bcqNbhoM3jsWrKeCMSxNlL+yqXSB1N0D0I512FzofYnTJzvzyUCLnpbRK+35ww8IXIG8/O/R+/o
 nUh3Ff58yJlgBh3LUOq2BezeIsWdx9kqeyOUIJWb6UKwcjqvAZMOR5bSmcCx4uidpP1nUEyaeli
 sfDf6EaWElqwOj0tKbOoJl35qK4NmE+L3Ov+MESjUqU/l+wGhCfTOfx19b6dgghMYT2DImJcvHr
 lWsRMjXCw1RAvdgX/C4n44fjbhgwQg1c/k0vp9y6dzjliYxrre5i3Auka7pmCo2Zzj9fD7JjboA
 a6o7BWEmJWXLYQolHHgdlwnooqUTq73RdKosWnnMM29r1Ennhk7MxVzSG/492o+gDE3ryF/qzvJ
 skaRYQn6O4YX3n8bEF0fjqzjGfRBI6NL3eqXDnFcbGDf7AL1MMe/z0vVrVzUEASd606gY5eo89n
 wGmHNuA3M+xfg32NBrA==
X-Proofpoint-GUID: WKotLCMEOjpY9tfvkV4Rj1q9F37g3h5s
X-Proofpoint-ORIG-GUID: WKotLCMEOjpY9tfvkV4Rj1q9F37g3h5s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4MSBTYWx0ZWRfXwr4kdQVtDAlw
 B0WSESCf5EXO8k5SHMg/cTuKvoAQB7JICXZkJRrhD7RHmz/AvrDEX+pFha6jEqbqjbmagnRSqlV
 pmxH5cw6lMAplgu1ezJp1dey2LjiMhM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

v4 is posted:

 https://lore.kernel.org/netdev/20261207224731.1740952-1-toddfreed@meta.com

Matthieu, the tc uAPI is the same in v4, so the iproute2 series doesn't
change: the patches you re-applied on Dec 4 are still the ones to use.

Alexandre, please go ahead.

-Todd

On Fri, Dec 4, 2026 at 10:17=E2=80=AFAM Matthieu Baerts <matttbe@kernel.org=
> wrote:
>
> >
> Hi Alexandre,
>
> On 03/12/2026 20:46, Alexandre Cassen wrote:
> > I propose to prioritize Todd series over mine, so I will wait.
>
> Thank you!
>
> I just re-applied Todd's iproute2 patches.
>
> > Todd: push yours and ping me when I can send a new version of mine.
>
> And me as well, so I can update iproute2 in time.
>
> > Matthieu: Does the history on my patchset will be preserved ? (I am
> > terribly scared about Sashiko boy :)). Will I be able to just sent a v4
> > and the rest will reference it ?
>
> Sorry, I'm not sure to understand the question. The mailing list will
> still contain your patches, and the links will be preserved if that's
> what you are worried about.
>
> For Sashiko, I see that you are replying "same as on vX": don't hesitate
> to add something in the body of the commit message (e.g. it's OK to do X
> because Y) if that can be helpful to other devs/reviewers, or in the
> note section (under '---') and addressed to Sashiko.
>
> Cheers,
> Matt
