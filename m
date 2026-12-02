Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235328;
	b=vk2U8uL5KzEcv3XDu+lPCk3l4OiQB1TOLE83J4pBvXC9ksyQO1nYneuHWr14gVnwk0Oh
	 jGKA2o/+sLVr1oPi+hxC/ESxkau3WsJh2erOPIXFcKG7ayGlE6fSdfydvknA+A/YmiIGA
	 n2hkDiT+TCCNgFqMK/80yH6EJJdyjiSC1kCCVd9AqSR/9eEoYoBkDE5wj6Rpl3Oi45PYf
	 6q/HyKvec0k+QyM3BxxA95LJqseRfV/jjVQ3hcxUF4Mht/zZhRZvo342CsIWU69SgRXsi
	 QVw8Um5fEZ1qgnJTZ/vbMgmNK2svmmpgbMto3KnZsboev0e2jmnT+ze/aivTlqcnr5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235328;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xQrZic0oP2deQLOq4Lpl0nIWjZeG9bAA9scKYMX/7zg=;
	b=j+W/zdjf0f7qzmEGz7RQnF2fP413H3Ho80HkJNlxfN1tC/2gnh3WzU66tUCRohp51e/I
	 9GrQJkkdMWdgo4kCbBsOucN/ydICjd/4zQxgAIh8Yj+keTy0punYW59T9eoBgQ5CCo2kS
	 v2invx4kzcU59qMLeZzIUY95jdMoGpio4L1KmXhOXEkjp1lM9K7fln5PBSH3LTTE3zAyA
	 JKUIm0ZCJY2qn0BA+xxC7fYLRmoaD9Tkowcg4IguFct84zIt3XQ1PVM0EAd6ID3iMjgg0
	 raIkfohue5HgUWoMl19l4/gKMLcrnBjZwRbrSX6OdEZF3Vr6YlERfOrBKXXIn8s272Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GNHuiJei;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TV4s11c2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C729A606A32F
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 18:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C729A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GNHuiJei;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TV4s11c2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796235326;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xQrZic0oP2deQLOq4Lpl0nIWjZeG9bAA9scKYMX/7zg=;
	b=GNHuiJei016jMgmMBS4KF1UySktkjChn+z+bN092z1xyITBscJLKvObHRcqlbJWKhUFoMu
	XY4J4rSVUBkW/clD0Ya9ex648p86+CbQlHRhSpNXpD0VeDa4qkgPR1MuNhud63GwPAncDY
	eT9VZwrWx4pJoViF8nEDvnUVHZO0/+Y=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-158-TFNgk94PNJiott93h-12ew-1; Wed, 2 Dec 2026 18:15:25 +0000
X-MC-Unique: TFNgk94PNJiott93h-12ew-1
X-Mimecast-MFC-AGG-ID: TFNgk94PNJiott93h-12ew_1796235323
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a35e1d2dddso108780315e9.0
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 10:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796235323; x=1796840123; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xQrZic0oP2deQLOq4Lpl0nIWjZeG9bAA9scKYMX/7zg=;
        b=TV4s11c2DW1h77mKoIYQvlOXhrsM8QaMt2YKhBd4Mg+DasQz8Ycyc2JOPgulBPH3Ww
         EcQMPScp4vDPAV0X65kDiVL8fbLgLCo/j6zAkhSAk7a4DQnsGzFLZ93FgeC/uWQ977va
         pxydi45W0wLVoBLsKlqIUnRTghxwK1PwwLWqc5rn01fXjDBbl38N7bqLMZK1hK29QvsR
         Zi/C61z3Mw3q4Ez8nRWYIy8ye6Z0IqAy1YPMC8NrC5rgGAfEmUVyWtHT3l1g2Ac6i8e6
         nscO6shH5Pu+D0+nJVWiNGey14Te32k6VYv2Pf+eMM6EGYSA0JPXRMhjVE90GdJI5IfL
         pBKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235323; x=1796840123;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xQrZic0oP2deQLOq4Lpl0nIWjZeG9bAA9scKYMX/7zg=;
        b=GOKiKBkcbbt1JuLFIH9TVGl8cZM9KhAMOzBBol3fVCWkgKofwmIe1ICA3c8DbvWvdO
         wF/9v3lvcUq339aEG8w7DshTF29GssN4HfmuaoIgTVIDgEwCvyMWB+hsK6NA7IdpjLQ4
         uwaCpmoeeDWmHnpDP/K3aVCtlVFL1gHiJ3W18OIUIiM8IvcXvKHoSczHFah2C30GLTzO
         ksqh4JTsa21VSWQf/b3HWSud8zmBQKwIzsqIJB1YOad7VWj+L8p+lwbNlyD3ngv7iC+g
         +IADvYp5TZpPKg28m7QUgZ9Ndvr59UmBWmgW/+OCRZHg8dKqaq/gyW913AuoWhYLk9DD
         EfLQ==
X-Forwarded-Encrypted: i=1; AL+hErG2SyzCZ9BQl3kaJm4O8UPt8M8R9JUtXPkhL2fNlP1fctgTQFuOXIpmct/Xe8Q6TMUqhWo1tjHRA8l83BLUAO4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8P5YU6p8DW+gPGMZr6/CcnkctLfjWla2M0RWILxsulptytTGyi
	SVnEkgIO4KMHDDHcQsk9FoxrShh3dTLg3Uk0lz5DfWG6HVdQUYeWyyYrzSI0p6qwGhG7nByF/Rr
	sKwWqSeH8UWHnDGsl6GWwxssHcmO2b4aL0J/q5bKA0wWTcX93OMKsEWjVnej05wlvtD1Zcw==
X-Gm-Gg: AZFdTZeCyJ02+PT+XJZQVrOH7o36r/v6T/QOstBmnrM8vFRBYRe6a4w6Q6RLI3yLqSf
	EGQ2ekXsRSXRbQmq2poPH/+5CJp9XmMOqLmZ78+u9EHmDVel7myYoUCVTCe/CMu/r1EhRXOMxQq
	3NESO/wYIrGTCkukzphJTefuZmQQGOfzkS5JiW7I22OHeob6gBJx6TB3L123bTAtcpvOAzUI3/4
	kpjv7YpmVYE655JfCDzZOq4HI7tN4HUJjV6RSzu9s49c3WYuRiSuvFSoF3nbcpI3d1UKsJ1VTPn
	STd7Sg+mn0itho0TsRn9kUfsIoSy4OFo55qoIkv7VOxnIm/h75KOzMXacuaGJEKyVDg1wJM5kbv
	fQPQmnlwvGdzoFlID5/Wyf7a+3ziWBQOjRRzV5F+xnDeUo69xMmPGL5GkfZoirh21Fwe9Gq/g8C
	og2U5in9GDfAiSJw==
X-Received: by 2002:a05:600c:a09:b0:4a2:1a:a129 with SMTP id 5b1f17b1804b1-4bb88829115mr859954075e9.35.1796235323102;
        Wed, 02 Dec 2026 10:15:23 -0800 (PST)
X-Received: by 2002:a05:600c:a09:b0:4a2:1a:a129 with SMTP id 5b1f17b1804b1-4bb88829115mr859953395e9.35.1796235322550;
        Wed, 02 Dec 2026 10:15:22 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ceb834dfc5sm646625f8f.40.2026.12.02.10.15.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:15:20 -0800 (PST)
Date: Wed, 2 Dec 2026 19:15:14 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, Shuah Khan <shuah@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Donald Hunter <donald.hunter@gmail.com>, 
	Eric Dumazet <edumazet@kernel.org>, George Zhang <georgezhang@vmware.com>, 
	Andy King <acking@vmware.com>, Dmitry Torokhov <dtor@vmware.com>, 
	Willem de Bruijn <willemb@google.com>, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, sargun@sargun.me, jlinbox@meta.com, 
	Bobby Eshleman <bobbyeshleman@gmail.com>
Subject: Re: [PATCH net-next v8 0/7] vsock: assign the guest vsock device to
 a network namespace
Message-ID: <axBfZ6dAEoqFJVBY@sgarzare-redhat>
References: <20261130-vsock-guest-ns-v8-0-5fff852d325b@meta.com>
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
In-Reply-To: <20261130-vsock-guest-ns-v8-0-5fff852d325b@meta.com>

On Mon, Nov 30, 2026 at 05:06:48PM -0800, Bobby Eshleman wrote:
>vsock network namespaces let a host put each VM in a namespace of its
>own. A guest has no equivalent yet. It has a single G2H device that
>cannot be assigned to a network namespace.
>
>This series lets a guest move that device into a network namespace. A
>new generic netlink family, "vsock", supports the command
>VSOCK_CMD_DEV_NETNS_SET which assigns the device to the namespace given
>by fd or PID, or else to the namespace the request was sent from. The
>namespace's existing ns_mode then decides who may use it: a "global"
>namespace shares the device with every other global namespace, and a
>"local" namespace keeps the host connection to itself. The device starts
>out in the initial namespace, so until the command is issued global
>namespaces see no change, and local namespaces still cannot use it.
>There is no explicit unassign as assigning the device back to the
>initial namespace is equivalent.
>
>The command requires CAP_NET_ADMIN in the initial user namespace, so
>that an unprivileged user namespace cannot claim the device.
>
>Connections that can no longer reach the device after a move are reset,
>so that a namespace which has lost access cannot keep using a socket it
>opened while it still had access. They are reset the same way as when
>the device is removed, so to the old namespace a move looks like an
>unplug. The assignment holds a reference on the namespace, so deleting
>that namespace does not move the device; only another assignment does.
>
>Because a move looks like an unplug, swept sockets share two known
>issues with unplug and replug: connect() can fail with ECONNRESET and
>leave the socket SS_CONNECTED, and shutdown() and credit updates can
>still be sent once the device is reachable again. These will be
>addressed in a separate series.
>
>A socket swept while connect() sleeps hits the same connect() vs reset
>race as on unplug, which is fixed separately in net. This series builds
>and applies without it:
>https://lore.kernel.org/all/20261117-vsock-connect-close-v2-1-db5388323770@meta.com/
>
>Transports opt in through a new netns_assign_allow flag. Only
>virtio-vsock sets it here, because it is the only guest transport
>that I am able to test against.
>
>Based off of Stefano's original series:
>https://lore.kernel.org/all/20200116172428.311437-1-sgarzare@redhat.com/
>
>Suggested-by: Stefano Garzarella <sgarzare@redhat.com>
>Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/
>Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
>---
>Changes in v8:
>- When the device moves to a netns that can no longer reach it, model
>  the behavior after a device unplug instead of a peer RST. This
>  simplifies the code by reusing vsock_for_each_connected_socket() and
>  dropping the lock_sock() sweep, vsock_g2h_assign_mutex and the
>  SOCK_DONE/peer_shutdown/TCP_CLOSING juggling
>- Drop cancel_pkt() of swept sockets, so purged skbs no longer leave
>  vvs->bytes_unsent elevated (Sashiko)
>- Swept sockets now behave as after an unplug: recv() returns -ENOTCONN
>  rather than EOF, and SIOCINQ may report bytes that recv() can no longer
>  read (fixing that requires recvmsg() to drain regardless of socket
>  state)
>- Fix stale comments
>- Rebased to latest net-next, the tap netns fix is now merged
>- Link to v7: https://lore.kernel.org/r/20261117-vsock-guest-ns-v7-0-7e522ea9dd9b@meta.com
>

Aaaaa, I tried spending time today to review this, but I failed, sorry 
:-(

FYI I'll be travelling till Dec 8, so on Dec 9 this will be my 
priority.

Sorry about that!
Stefano
