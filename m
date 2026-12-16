Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409084;
	b=cQXQcYS9KJqSUVusbaR6CaBm0ibT80ekX8R5KypQNhndI404QJytK+jD8Uerhs62EJVj
	 k05TouYDmZRmfWffBwN8JkLpK49yF1fIyY0E2T6WmYbEO+9+Kuax38/s3Xls/bTXr2PYY
	 KtsUx/mGxSSkzGdnz0k1ItNMpk6Z2+Y5UiseYv/F5OZhpKxcgDIpxwNOXYFcadbblaIg8
	 G18kcSf/F3e4xmHEG+oofEfOiIN1pq2OLXr+hjDifxDhTQAJpWiq+yKC3q8XNN57ZCAhN
	 64fAax7R5NiTUV/zJDMpCPap/ZIB2cMgWLtylBuFjwGUSjHCCakHQoM0IAQ9vNQx8Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409084;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZJ+MxBw4yP0wkb+dNHr/lCCRYxpc2Ey1rcDsuOi79rI=;
	b=mAxjDzYyPDC+dKkCz2zzcOGPOsEl7GNXl5iBzQvj9VWrsMJD9Fn9Ip/ICfV1RGYYD9bH
	 dar4Ypnb2nOBzOsPboMeQ/79dTVdlWujYoxU33bEGvbP/dRYkO2YciYSjw8eRGF/ZMesE
	 xGYdmOYMiFCDsNS4ID+AaF8rVVbLl576eAuNY6uBTVH41SH2zQJrYETOpGztNtSuV9Gew
	 QlxWCXuuCjkksRCv2T80cVMSEl4WVcPcvgvO3d6ckEDUgba335WHyP5jl+QT3XyB1xKGp
	 zWdZRCLX/mzT2jYGC0dJSg5xiGj6CDAG+dMipTlxikscvoMa82edBmnJsUeq2/7mBfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V3vPVRwu;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="b+/omGtw";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B44606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 08:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B44606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V3vPVRwu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=b+/omGtw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797409082;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZJ+MxBw4yP0wkb+dNHr/lCCRYxpc2Ey1rcDsuOi79rI=;
	b=V3vPVRwu0sOI+mWIG/kpLLr/3BQJsjFL6cQchAr6vtbAm9mt1LC/Uh3bWsUocoCKqDQ1TI
	6DWNrvdjWO5m52qpmZzw3UMAM3ukOM8h/E0oiLyjNFxvu09yU2PXw6x/5xR4QD1TdwDBQK
	2g20HBmtlrw+aOWysPR9umj9bHj3cXM=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-208-Qk4kPPetOyGIyUdDBoghag-1; Wed, 16 Dec 2026 08:18:00 +0000
X-MC-Unique: Qk4kPPetOyGIyUdDBoghag-1
X-Mimecast-MFC-AGG-ID: Qk4kPPetOyGIyUdDBoghag_1797409080
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bbe929886dso15603465e9.2
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 00:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797409079; x=1798013879; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZJ+MxBw4yP0wkb+dNHr/lCCRYxpc2Ey1rcDsuOi79rI=;
        b=b+/omGtw477Xxn2ELM/Gm8sCJx8cp2XPEA1o/70YEtSVsquX8cVr/Na3yJw8T592EN
         1YDjP5kKt6HzYzZFJNNrQsFT8YBBSiInrrtIlDqO+9Kmb+wejbA2oPqwvJp+kuzhHvQs
         WJuLvW64y68pFNPbU201Q2zKDdhGLYiGwUq4LpiwOHRJMChj/wMoS/EGuNLoyIipsrB8
         5CHd5S1qvWFIKs9KRR6hxRPxRtzdNOZSILnp4gkjK+Yxa2IdS99iXSGBaJ4BNHpavtSY
         Vpn9A/YwXBsP0wH6s0n8zCAwQyDJSsZNtwYUv9yF0cZj/iBj+XNUD5md+wzrExSOhVIx
         uUtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409079; x=1798013879;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJ+MxBw4yP0wkb+dNHr/lCCRYxpc2Ey1rcDsuOi79rI=;
        b=B5dRYVDqSwg8ZA694VLCPlYetAuXwEaRlrKBujW88n36es8H8422GtrigUhTHwMDeM
         PXyGKanwgMiFVdVe++KYeEvJI03sPE3+8BBSlsEZwunahD7eiYF27wdbe0z+55n+6OPG
         /ctbupuFpIbiMmh3oDokicjvQ+U/DjQkmORGOvD5uqaHTHsQR5KMVX/rIG1hDrt6akHu
         jKBZeBzyRyVTlURrk7LOPqsBqEjtEn1/HsJ94scyORs4YwbBKbDePNWu5fqFkTohdcrY
         DH6CS8tixmAbOIzyxHkeKpnHEvrsGprquq+mYsiaf7FtpNtM0I4NEkgmk5JPuSKvgIrA
         Zuiw==
X-Forwarded-Encrypted: i=1; AL+hErFQF+IWMkbRc36aCmPhIzESW02WSNUwZVzA4iQNyp8zTPh6+n+mPgFFtlS7yS7J5+pksoFITY4Maet8sWGTsyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHv637SNuPZOBIh1lhd3GvaW85pubHCnD1uTG011dwOya2FLewt
	q2WtYeXCU4eACTFoYsueM+5VJ1lIa/xgrg9MEFnz4FGMOJ8AJL3sNFPTJEoPn1OfT8vs7oGoJWU
	KwuBIMBmYoPs5cj0uu1+iXhDARsTW60yEH9s4XsKfLVF8rdMgnYdv1hecr+78XlieiOO8b1uR8i
	/28Q==
X-Gm-Gg: AZFdTZeJiw5VUI6J0MT9DK3zlPxF56XJcyG0y0+aG9Q9hdjNeFR3ySOt4KwIJBqQg/N
	D0MdYMjztpxXgCNU7sxIb+no35DmlXKvqx5mRz9RCOunxGWoh57BgbxP0iNc/EsSwnK8uE3/0IY
	BcPqkd3YT8hls1yUg/1/n8qfKJ41U7bRlifN+Nh2Q85507LTXwx70nTwT4ztXrdTJLdBWPdpCQw
	ulgn+O/b4wEGBiGce2N7dsSLLAC3cVjQXV2rNy0VwikySAa/5PCdynWMWq4We9H/veXhNm99+cu
	0Dpq9e7ViCWP7WHPSzC5NYRrW3+Gq0/vbZnAmf6gekcM5GR58BSGEr/SiOfYAZCl2l8aEmMFT0a
	Bk6DxsWNFLz9mE3QRSt/1yBL0xx4vUOwDgT37YZxyvK+3khuOQsh1hRkEfIBsdA==
X-Received: by 2002:a05:600c:6610:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bd92bf739dmr33467425e9.0.1797409079415;
        Wed, 16 Dec 2026 00:17:59 -0800 (PST)
X-Received: by 2002:a05:600c:6610:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bd92bf739dmr33466905e9.0.1797409078956;
        Wed, 16 Dec 2026 00:17:58 -0800 (PST)
Received: from sgarzare-redhat ([94.32.41.25])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd31e9sm118813935e9.14.2026.12.16.00.17.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:17:58 -0800 (PST)
Date: Wed, 16 Dec 2026 09:17:52 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Shuah Khan <shuah@kernel.org>, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 1/4] vsock: allow SEQPACKET for local-mode same-ns
 loopback
Message-ID: <ayJJIhfmyZRtZVfc@sgarzare-redhat>
References: <20261215-vsock-ns-loopback-seqpack-v1-0-c9a98e4aeb34@rbox.co>
 <20261215-vsock-ns-loopback-seqpack-v1-1-c9a98e4aeb34@rbox.co>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261215-vsock-ns-loopback-seqpack-v1-1-c9a98e4aeb34@rbox.co>

On Tue, Dec 15, 2026 at 04:58:48PM +0100, Michal Luczaj wrote:
>Since virtio transports ns support was added, SEQPACKET socks (unlike
>STREAM ones) have only been allowed in global mode; local-mode same-ns case
>was broken. Flip the enable switch for SEQPACKET. The actual ns-to-ns
>validity is checked in vsock_net_check_mode().
>
>Fixes: a69686327e42 ("vsock: add netns support to virtio transports")
>Suggested-by: Bobby Eshleman <bobbyeshleman@meta.com>
>Signed-off-by: Michal Luczaj <mhal@rbox.co>
>---
> net/vmw_vsock/vsock_loopback.c | 2 +-
> 1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

