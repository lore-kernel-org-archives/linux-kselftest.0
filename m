Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691644;
	b=eHhkt/e9hXB7tHey88W/Q2Yd/mVSU2Nv3dMF/1SbDVhiryLW7LpmXtkCCcBg0Mp1yChT
	 s3GkD2FWzhTkBDrfwqIuk7CAHz4S4cDvvdB925+8WhCZ7FHs35Q5OPPXiIoPDkUTxiYBi
	 6iF44KuNTa8xPjVbb2lj+shP/zJbFPj8d1oVJjVhX//PEga6v7gjbQViI6f0uyOrystwM
	 rHNXvPwy5ErskNb2mRn21Fh7TglEuJ9LT+0NeGE9emBDpRnqjuAtS3KNv08bt1nGjfymx
	 pdwad67/L0PH0Gj2Zm+Iog0ElVuOGvPEBftcxTuo2gU/zemVQ25e6yF3lIxBn7f/ITg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=/K/IYdiRNy/37Ok9JRsGenl7UHDq2L88xRUrPB1ZaG0=;
	b=lZb/NZMlhByRnUNL2eBBbwZz4jkOnC2spYf4RfBM9/AN5QSudLPrLFFBN0xGcv6YjUnh
	 ZaCOpfTOOMSkHCcC1s+Bvw6RKatJM29pcarzDzNtUf0KElH1p+h5l7Fxl4bSTi9ov7ajZ
	 MEdjVM1OQJ/jsW37o/5UGeeZO+5jMRDB1pUXLTpF0eNMEythieY7iCaNG++W2Dxi14iW3
	 Jmf/+iW1/qwPb5SopDYlx2RCkzNVy9wkSeu0ADSEU0a6simFef8n495XfAZtdnd0KndzM
	 gR9Gjjhi60euY71VtFLugnOWM5Yl30DylYsjwW7JIixxI5el3yL1ZPaPijAsj6ozkhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ohmnslhy;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C5BD606A32F
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 01:00:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C5BD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ohmnslhy
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-91256a7b7b3so62078436d6.2
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 17:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796691643; x=1797296443; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/K/IYdiRNy/37Ok9JRsGenl7UHDq2L88xRUrPB1ZaG0=;
        b=OhmnslhyyCTGz+0uKxBqkAWRRBmUClZeF+DgTxIfTH8NO8XANZbxxDSVnBnfffPs6y
         e79nU3qGXDaWmrQKQGKFd8R6o3We8TX1BMB4RyRbwIBscp74zs8XjAK9Kov9AiNKKA3y
         qmjF0SBsSKKW87ky4aURNSEQvP8WABMSiiEHM2BPR+v/YAtwiVhpMIf+vQOXX6WmEsA0
         IRgVnHsSOMQ5AgMXTS0lcDTa9msv8gV1XTP0rl8jfEXHeJ6XLgMrKEXFJ+9sSGhDydu7
         wWhhKcONHtyO0mK/pOfvwBvmIDiniiUajC6FpSJ6sI7EDlzQf05NezTPndmDtApVtHGf
         /NRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691643; x=1797296443;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/K/IYdiRNy/37Ok9JRsGenl7UHDq2L88xRUrPB1ZaG0=;
        b=rYu8bjX7OKEfBOtBR2EFrIBpNeX5ck5SD78Y7m4zcLolWzgYkoH///bvZR70Ki/7T+
         Al0slMrUNLnwicpOK9oIp2FTS3x5J5MnAgwtiNcUf8M9A1WRT+kRs89XpnWAfd6Rh4Xy
         ejk+3mMSMx3IlJdzqGGefvdLt2InX6Mg9CkkqYMblQ1erT7UF1WQC7eE4Dl2Suj8MhhF
         n0oFVXODynd1yutZOCZgoImX6+jqTNf1Nz/1LMxdal+hRR2IdVBnBD4BWgWM7maxEaB6
         9H0OCEjIvB1URFijPWFvPRLeujMKWSYpFFrGRsbdq449cRLnsNEPRv+2enFzKa65fXG6
         f6GA==
X-Forwarded-Encrypted: i=1; AL+hErGGQkoznF3HC50y8x1+zd4lCkJfZicRKZT4BsT7kgPuqUj/GkIbw1GjsfY3cm1VNGLv8qF3eHmBF2oWE0OyAes=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD8x+QXfqXB2M/dLRjy7jAjPIDVwK7j8UzU23018KH4hLhhuVI
	L7tBZC337QmkHMzPfTujvXdw3ksktmHmodExbA1+bP7d8fpXSBan7IMTH+ObNq6katjfElPLNfi
	Rv2zPPWlbcg==
X-Received: from qvbdu1.prod.google.com ([2002:a05:6214:9a1:b0:921:3d96:cbb9])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:c47:b0:91c:74be:97ad
 with SMTP id 6a1803df08f44-921e2684724mr191427096d6.44.1796691642659; Mon, 07
 Dec 2026 17:00:42 -0800 (PST)
Date: Mon, 07 Dec 2026 20:00:41 -0500
In-Reply-To: <axEqwoKBn16RFXBz@fedora>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201-bond_broadcast_updelay-v2-2-969e1844f2c4@kylinos.cn>
 <179627939278.3146.9699110701797983880@kernel.org> <axEqwoKBn16RFXBz@fedora>
Message-ID: <willemb.39b81eba20335@google.com>
Subject: Re: [PATCH net v2 2/3] bonding: update slave array on link change for
 broadcast mode
From: Willem de Bruijn <willemb@google.com>
To: Hangbin Liu <hangbin.liu@linux.dev>, netdev-bot+sashiko@kernel.org
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	tonghao@bamaicloud.com, razor@blackwall.org, shuah@kernel.org, 
	jiangjiehua1@huawei.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hangbin Liu wrote:
> On Thu, Dec 03, 2026 at 06:29:52AM +0000, netdev-bot+sashiko@kernel.org w=
rote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issue(s) to consider.
> >=20
> > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 (2) =C2=B7 Low: 0 (2)
> >=20
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >=20
> > - [Medium] In balance-rr, updelay is ignored for good after the bond ha=
s
> >   been switched from broadcast mode.
>=20
> This issue has been noted in the commit description.
>=20
> > - [Medium] bonding: stale usable_slaves in bond_change_active_slave() o=
n
> >   LINK_BACK promotion
>=20
> This is a valid concern. I'm think maybe we should remove usable arrays
> for broadcast other than all these followup patches.

Is that sufficient. Notably, no need for the contentious revert patch 1?

Just keeping usable_slaves unused for broadcast and checking
curr_active_slave in bond_miimon_inspect()
