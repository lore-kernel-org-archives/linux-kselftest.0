Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796938396;
	b=q6lz6r86Jv7bL4f9OcefadRzCShwXLusQ8mLkV83PUm/pNG0EGZ2FlmlOC1ajrUB+nJy
	 pd4emSQUKBqQj6EDzANC+uZIdPIgoV67aRP9LJQAa1+aiiYi3ym/JA+M2Pv3H3khAV+E/
	 //OHX8r0g0NiC8CKUPtVw8dwbyV9IIEqu/ZlC7VASpHM5KRZNcTuqciQY5DDszEoOFmD2
	 OEFGzHfKVNpgHK4e78iDK1onixJetVadqnP4HUhvNAmYSeO3GW9YP0N6lBOVP53CC8x1E
	 RPogVT50yiirIv8hhXQqExxsAQUVSKydk4xn9Lks69l+7pcNXd6a069viAjjH+LhAcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nCzEkSR6WxRXv9NL0P+MXoTQ/sSN4R+9bmFpgiDDgF4=;
	b=ysh9iFdosw5v7fiuihUZWXYHxmXfSfhjOjzJdnFsRBC8+LRQteSExcs9W3oWhQUaXqUr
	 VDuUweu/qcBz0eB2bCmyYroG02DW2WbfQuL4g3bsFAMivgU+iSYitsyQx05OcSYOiVJ5N
	 lyiT3ykWAWQLRjc9otXizVmAM4j8JUqWKI/2nG1vxdoJxeUmwOxKfYg7tx+hU+ivcs8p8
	 7oSzK+MJ57pUS914rZpDVvQd10JDWtN5wqvw3jx0N+AtNW83Qnp/dFaYd5SqBGSrNdIpv
	 MDweJBNefo+HNZJbM2J3IIVdOoW1j4W0DI7lkOBVQZoirJWnBbDlYK8Avsrz/rezBRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="faECLY/5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B201A606A327
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 21:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B201A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=faECLY/5
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so3863a12.0
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 13:33:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796938394; cv=none;
        d=google.com; s=arc-20260327;
        b=lat/KukGYt07eAnY74gSVdQle/SW4mJt4+MP6bEVjbHX+f/TrcMTAC7YqbqY5oKTzY
         NPJnejbzSODRJ+NA/PjPtornEPghdbsdsjqcN8V9BtZFS+MHoNPOfdbDBLP9OzmK4bO5
         MBYIlAkN/PH8mh8uSaJzfpnspZD0+Qech/FX/OBk1P1lHekV9lpuKXt7Z26EqZOkthQd
         TJt/dXGrgjeQL9GPtkQmvsFi4W3oBP2SXEnJmPZUpR9MCbla/XUEeqpocUMTVxgZbS1I
         C4kcx5CialQHaGay9Auu4PhcSLh2e67gyWeNk8NIjL6iEvGO47/jdNOUec5zNLSFAsIp
         ue2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nCzEkSR6WxRXv9NL0P+MXoTQ/sSN4R+9bmFpgiDDgF4=;
        fh=FTB+f7xqPLxbKoa7nFs/ZGB4MI1G/RMiLQzyfCOkmdY=;
        b=CSRd2XX0K1orAk3jfwgiZCbg/ncs4+FflDJMG1kluojQmnA/k4BMWh7ZmkjC/62zxG
         gDE7GEA4YoCuAMBK1LKqJra1LGVVgOnMGr7ZTVHBKKCZ9Q+DpQjdVz3dKESS4ZphdP+f
         KeXuMbeR8PngpL+a+5W/EogSkScUY8Yor1cQb5re3CJuy7WhFRFQbhg+Xhv5R9ohLZq/
         PB3/19n2DzGZ2BSbJ1IxwYoO88MQHvAjatsO3n3+vsXU+avA9kxqwHp50cQRbQeF5Nq3
         0oVhDeyv6THDLjKy7VtdKaa4BsiFjzqIXrhpfnby53oSPDOy5AXGxafTKiwY323LH0bl
         8gFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796938394; x=1797543194; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nCzEkSR6WxRXv9NL0P+MXoTQ/sSN4R+9bmFpgiDDgF4=;
        b=faECLY/58yoWa3x+5j10HsfCqDk6QTm3FYb0OpytdCz5z2wfVap/tx1mYrnCemYKlA
         O6YQGKBWOYs9m6vXiMkZcYQgRbFBBkSyb+rajEGf40U7DBBNJj3AgI9cw7TaTipF9oUq
         rBiq1NGScqvs/3QcBh7rSpU69RB6NNRvvebgwFaJUQueK4XBWMycVau7MESpPGbeVHTp
         642HCLJH+tZn8wGaG/cG7++xBXYVkKxFZkIxyExf/np5LsXN3ANCSEfsKOENH9jit2tJ
         +yfY4W5Iw8dWOv2fso3BNOeaRzPUy3IxeTbh4qoDNsK4G+b2j/I/llm3nZ1LiJXr21Ud
         pjTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938394; x=1797543194;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nCzEkSR6WxRXv9NL0P+MXoTQ/sSN4R+9bmFpgiDDgF4=;
        b=bUQyWCgI7ca//HzavYy2mpeTcwk/jFfcd13FxrPEPvynM/s1QSD8mIKZe+zZwYfFNg
         FRix3jp9W5yPpJiVTliY8UTYQwZewAbKXBIiFDyqdGLqqsbyTWXYVA6G4fxdhW9HDsqT
         MeMpTVCN6GcKYolPdCp/sOCp19mVTfguazBIHd6JZJrR8ExDA6/3x9ae9mAAB3FgJchu
         vMQa+PCw1gJZsBk+sZ/kRtF6bgmFVOOLgRUDzpq7m/IK1AvBaph5ABItBzhguPmj+es2
         AkDZDi8QM/DOmDXU5ccfS2qiaysKHufGPTLcEmJg4kGiuvFy0g2ruAAI+M5VzSjKPB6d
         UZcA==
X-Forwarded-Encrypted: i=1; AL+hErEA7+N6V2vXXBDxZHKTHteVLfEQJ23JQ7Yc0xxuBiER/XcAV0BHiW3eKfLnvLX2sNR04K3bEcyuwC5KOfut0aA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOB/UXt7xTfvoHexc/9+DDDre8zBGJXBl3j4n5MkV/vRsTXsuJ
	9//aXCz3POVU4N5TigtDxn9gCf63KuG6mWVf25/wx9Do0vMzJFsrSFcr+EUeAczb7AllKVE1Rlf
	yGn9jn/d9Jza3buKD5IzNBMaCRaUijrmE2CZb95QA
X-Gm-Gg: AZFdTZdVGzi3GieHx5CbEtbF2948lsZR+wo8k0PqZaAsqzc0VwKPOLm+XuqZj1AsvOU
	TcUDUtNune4aGYqFqs2wcgnBL62FQXnZdlgAwwRQi9W+ekrhV8du6iZZr8iXPiFcObyAMkpQE+q
	JHXY36WK1VlYw1F7UhpAMC6I1ABfWEiRFDjwUp20G71/Ssv8Wu7mwd17bcnkbQ9OPWRSOLaTc7H
	ULg5IWZ8begEt4qogNwj53n29tMn92w7M2U8OhUVJtYhQabM+8gLDlgz4/rrv3rtJsoqZsfGyZf
	eOCtSs/6840vl/yNuS2t4bxJZfwNpMAWloOkdzHrsujcO4WDZ3gl9m454ZMB8+u6F/GvrraP5fE
	PWHUAsbDb4Cb1ecM1zOWBfwlpw2c4Yu8TF7hy8IeJENzuqY6f3BhGS4MALbJam3ELpvvdMv8aC1
	ikNCNhAC2DRSHrnfAXO9IBKZqaz8k5d8z5HCwYDUqv9jHVgj8Y1t3rWh2eylhrxqYiWzqEkw==
X-Received: by 2002:aa7:d64a:0:b0:6bb:d5a2:730 with SMTP id
 4fb4d7f45d1cf-6c1a3858df1mr3552a12.8.1796938393724; Thu, 10 Dec 2026 13:33:13
 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204231030.3815575-1-almasrymina@google.com>
 <20261204231030.3815575-6-almasrymina@google.com> <713a87a8-7028-49a1-8aa9-010b6df35cf0@nvidia.com>
In-Reply-To: <713a87a8-7028-49a1-8aa9-010b6df35cf0@nvidia.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 13:33:02 -0800
X-Gm-Features: Aa3M54rnhy591UZHpAn-DImC1uXE5qljWsYT1FIgifNw65GimGx8nuMWpat_quc
Message-ID: <CAHS8izP-1t5aB+5Ztbph3=igU6PoZ3r9yHVrBu5MRH4PNWJQmw@mail.gmail.com>
Subject: Re: [PATCH net-next v5 5/6] net: propagate busy status on memory
 provider uninstall
To: Dragos Tatulea <dtatulea@nvidia.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, David Wei <dw@davidwei.uk>, 
	Pavel Begunkov <asml.silence@gmail.com>, Jens Axboe <axboe@kernel.dk>, 
	Weiming Shi <bestswngs@gmail.com>, io-uring@vger.kernel.org, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:22=E2=80=AFAM Dragos Tatulea <dtatulea@nvidia.com>=
 wrote:
> > diff --git a/include/net/page_pool/memory_provider.h b/include/net/page=
_pool/memory_provider.h
> > index bceb5f7740e2f..82eac3feefc94 100644
> > --- a/include/net/page_pool/memory_provider.h
> > +++ b/include/net/page_pool/memory_provider.h
> > @@ -26,7 +26,12 @@ struct memory_provider_ops {
> >       void (*destroy)(struct page_pool *pool);
> >       int (*nl_fill)(void *mp_priv, struct sk_buff *rsp,
> >                      struct netdev_rx_queue *rxq);
> > -     void (*uninstall)(void *mp_priv, struct netdev_rx_queue *rxq);
> > +     /* Called under netdev_lock(rxq->dev) on device unregister or que=
ue
> > +      * unlease. If @busy is true, closing @rxq failed and hardware ma=
y
> > +      * still be using the page pool.
> > +      */
> > +     void (*uninstall)(void *mp_priv, struct netdev_rx_queue *rxq,
> > +                       bool busy);
> Why not add a netdev_assert_locked() instead in __netif_mp_uninstall_rxq(=
)?
>

You mean to remove the extra line in the comment "called under
netdev_lock...". Sure, can do. But needs a tiny bit of a rework to
make sure we only assert if p->mp_ops is actually valid. Thanks!

--=20
Thanks,
Mina
