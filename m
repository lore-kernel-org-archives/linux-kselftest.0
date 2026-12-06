Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796554117;
	b=FnhU1Wvhb5e2il3w48kNgV2wpfTKzY0/O4qW2VMZwb+4GM0qCaHHbIoNmWELk0b9cGw9
	 Z/AV13aFiu3j5ghTy9vsLB9vLfjNcj/p0RlLprrgvhO1xTBbdZnU7XRkyrwBdienqe4E2
	 KdKS0CD7Dl3IS2DdFOjGqGutu0Svqh0zPQN29Sp++tulKb5k7OnvJbb3wkex19oe7jZdK
	 D8vwYdFJ9AwyxzoZVR9d7Mkm6ol9XXiblDA49dAfS8TJUfWHkfjGUBdDKDigT+teElpME
	 ha1W5nGCnYlXXuLCwigcB/o4lYbRu0+hOutAVF90I1T4qbY3jlOBQn/y6lofh2ps7PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554117;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qKpy9J8FX8M06cKbjgRj+b/CT4brm0/kimIl63qSDog=;
	b=1GwOW/CswQf29zBHaNuqrudvn0l9UGmTxKYgDYhTiXOJ95/vS9NOt0rsPKhDLJqSkKL6
	 Vaed6NdvIxjlj6jxMmNYb9FRrUeGuTbrM+7KEowj20O4ynqWkJMupVu4N5T6Or16Sgdp5
	 PYe2ote/wY9PTVdrXOYn3gdFWHuFcvjavbpUR+L+DCMOcqybrUoE8bdex7eMCH1aSeZW2
	 Vk6N01DyH/jxtKXIB5N9X9aRJJmKkefteNMBEJ7gtCdaR96MGpmUHvz9jr8amos6I1kd9
	 gqlfE5+fpmkA2MXZi2OxquYamRLl/5fPEJJhdbdNG1JzL+vwNpHVvmH5u/s6hbWbaXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ubuntu.com;
	spf=pass smtp.mailfrom=fe-bounces.ubuntu.com;
	dkim=pass header.d=ubuntu.com header.i=@ubuntu.com header.a=rsa-sha256 header.s=fe-953a8a3ca9 header.b="TKPgab7/";
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=h0ZICsak;
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CFB4606A321
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 10:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CFB4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ubuntu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.ubuntu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ubuntu.com header.i=@ubuntu.com header.a=rsa-sha256 header.s=fe-953a8a3ca9 header.b=TKPgab7/;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=h0ZICsak
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ubuntu.com;
 h=Content-Transfer-Encoding: Content-Type: Cc: To: Subject: Message-ID:
 Date: From: In-Reply-To: References: MIME-Version: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-953a8a3ca9; t=1796554111;
 bh=qKpy9J8FX8M06cKbjgRj+b/CT4brm0/kimIl63qSDog=;
 b=TKPgab7/U/4TFQSsyEm690Zzn67lQXA3vSZF2y+9gm5XUEKX4ELim6U4Z3SjAKYF6fsQO4bbE
 dvnXHqGtkC5H+gmUTeAEmeUJ3TQRVv+jCkzzs6B0cWw3pfflhYzGYWz+ApAd2acQF6BMTvEZP4F
 ZUZhb1I+SPYAWrvwoYtl1/3gs59WpEXiTnSq/LC5v2ix3WFJifh4xuHkr+cbGwM/v1notFlJBAY
 o3ZVgg1EYTXurE9adp4IJyCjbaQ5vfjvcei8NfyDX5mFqOn0Plyu8QpQpT7RrwwEXaWgQSoqENT
 rybTl4rzNyRgbuAYXDfqoI/gw05yJNjfasppsxH5kA3g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: Content-Type: Cc: To: Subject: Message-ID:
 Date: From: In-Reply-To: References: MIME-Version: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796554111;
 bh=qKpy9J8FX8M06cKbjgRj+b/CT4brm0/kimIl63qSDog=;
 b=h0ZICsakEMzxcAb5L9vy1NDzdv0Wv33lLtQeUnuIuK2ihK6UOB7J/lMUnq2uTSyc0kNV8hkpu
 xIpdMp6ufKL6YkoHpvVGE6f3BmjSyPLYKYTzuCBmNhZ3xb19bzS95g1In2o9xlOEIX14aDdo4nR
 tLuRHVSN0ObVEU1EqZENCrw=
CFBL-Feedback-ID: 6b153d7a5e0137d5679bd1dd:51b3c4b3d3f41fb5420dbdf1c222b5de
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b153d7a5e0137d5679bd1dd
X-Forward-Email-Sender: rfc822; r41k0u@ubuntu.com, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.19.48
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-53dda625f63so1657549b6e.1
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 02:48:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG8c+qyvhnIh1YbH/kA0iDJyrArRXu50XWtOwWexsDFwcdFfGztQyTN40nDkAbgfhp24ZY4F68MCKsZhJfWXpM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lbEdQLOgSd6KHGah7flwKMc5RYH3ZvI3FjTc5nUsWsgXsjqxn
	TICUpeC7FamQyV5E7xaTe0Lhzz1D8kEwpKkuODr+lio1N9RpgCwsckU/3ObxyKQvZItwZJqDutT
	+DaW8mWXWLGQWIY2+WyaalnGAZ2ZWP5Y=
X-Received: by 2002:a05:6808:178f:b0:571:7119:5855 with SMTP id
 5614622812f47-57f208af8f3mr6488257b6e.52.1796554105442; Sun, 06 Dec 2026
 02:48:25 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axPUDKyHAFXUXdp_@x1c> <DNCZG0FYOXH5.QSJMLYZN0LS2@gmail.com>
In-Reply-To: <DNCZG0FYOXH5.QSJMLYZN0LS2@gmail.com>
From: Pragyansh Chaturvedi <r41k0u@ubuntu.com>
Date: Sun, 6 Dec 2026 16:18:14 +0530
X-Gmail-Original-Message-ID: <CA+UVXwRFb=A5mKiEypZO=yy0hbY30Mo+v=_xUA1yozjj-sxkgA@mail.gmail.com>
X-Gm-Features: Aa3M54qTNg5jPwb6iRuNbEWlwUF-aQy-wk-Mud9JBRhe9fTL_MQMloTQ5GcUmO0
Message-ID: <CA+UVXwRFb=A5mKiEypZO=yy0hbY30Mo+v=_xUA1yozjj-sxkgA@mail.gmail.com>
Subject: Re: bpf: tail-call targets bypass max_ctx_offset checks (OOB read,
 KASAN splats)
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, varunrmallya@gmail.com, kc@kcsrk.info, 
	ngs@cse.iitm.ac.in, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, yonghong.song@linux.dev, memxor@gmail.com, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, yes. The attached files are not patches, they are the bug
reproducers. The patches have been sent as replies to the first mail.
Lore link: https://lore.kernel.org/bpf/axPUDKyHAFXUXdp_@x1c/T/#m9d34e66b851=
bfcdc1510bd57f054b404089fd516

On Sat, Dec 5, 2026 at 11:12=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Sat Dec 5, 2026 at 9:06 AM UTC, Pragyansh Chaturvedi wrote:
> >
> > [sources attached]
>
> this is not the way to submit patches to the mailing list.
>
> pw-bot: cr
>
