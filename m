Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798062987;
	b=HMMMk8eMNMUkeAOJJi/s6em5KG74/ssqvGo1Lm3Q0WPCERvTSitLoBNmx/YGp5eZp5fI
	 1Afnyz3t3+4P2OpAHeOnWPceatxnJFOaJGRFs6HikpReNkROOBFGDj8175f1xTT2JzRlX
	 ytgkAABtx2DOoIMkZqC4Gc0pFKRMHH8zskTDF2U1H33CmTQCRjjFRXCjBn47mhXhyl/3g
	 xcFPOy5xXWPsPR3iXrJUqNPJZ02PDqyapiYXdkuYsdMqjpAQj6BIG38jRueAZFTQSVLoX
	 8TfHRWsHNTYoASJvtGOCsADsBb9C+oZM6LPkeeQVlJOVdip+Kw2DcdSaMixhCElNSgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798062987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=F7mcoaN5SvLpEYzh62VbJsTkiFQ3j49G+fsIyVjIdKo=;
	b=sjEJmaWbgeg08vJ+/aAfanCWZx9Q6SIVkkDKzNpluglXEAKRszdk8toDDbQuJwkRhdnd
	 4JyYTNQxxOkfRj26qwzYxfKcRTpcBdOjq6Ey6llaD6bASnLT8zd5pUhd1pYmKxloePVSB
	 OQPe9pg9lv+Jf4g26MMkwfxbfJ5LZeBn3TbTcB73INWdhZeZ+MHrAm+ghBiY4ES6YTTHw
	 D85BFBMdF4jiXx3p3/j+s0GanNHW6mFEi5VSPjsglbqNf8KKavboDsWLahG/zq4Akrzwa
	 Ov4AM7xLZ/WYvglTN5c9T58cHaEX//12s4JODbxxuhOZ9WdjK94DwwIpNeDmWKCc/rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q/g23oaG";
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E846A606A336
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 21:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E846A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/g23oaG
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55eba406428so25325151cf.0
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 13:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798062986; x=1798667786; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F7mcoaN5SvLpEYzh62VbJsTkiFQ3j49G+fsIyVjIdKo=;
        b=q/g23oaGFgJkQFNEBjTHV1DB34vpRAds/DjP3sj4u5AIIhFZX/qNWY5rS/vgkCzfE7
         ZxyXcdFB+7SFdet+xDfgPE6UkKoeQ9z0MG0IephepRxEpFvRcZnCfmDu3phPOyjedCvh
         w/jTRglW3kyQUuuebl1zCl8FoDimHWkKUK13HGHr2vzWRV0veMQjZUcxkBnXyZi1azeU
         7VOKpC0QOw9jeNU36JN/p4hyi/nLO+qWjqRZUqS6zxsCMUe0jwOGarp5RYZX3/AuVGq6
         gWivuPmAE/GzGBvZwDDcX95ZPQ6ONmOthTTZ1VSjGSJeispOlZ27wz8QDmceVbnxEUIC
         IS/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798062986; x=1798667786;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F7mcoaN5SvLpEYzh62VbJsTkiFQ3j49G+fsIyVjIdKo=;
        b=LSF6cEA0RzmVe/w61N1Wc0O5gEVOTtKa2X5OU/KfylStyBQwdLTZbPfk1jLWF65B1V
         GmKOlA0QpXqO8GkMN9PWUwIt6zuISED0kHk+EbEvPI2WiR++8H6HIiswkflmkILo8xTo
         xUB88Xn2IA2axQUsGxydcQAixxl3F6Uro/obfftE51jRzIQo5RVaP3Ap9NZwtbNP9KsT
         ykMK/vdm1QYs1IbI8cVm7tmglSY4QnaH+/BbnjG2aKgG+Asf7O4niPUBjTrrrqAHe9lT
         ANrBat8p1lmIAslcZZoRB5lfzl1fjckMty7a3qqgyDMr8mqysdX5WJLAIMKUO9+Zzg1g
         K02A==
X-Forwarded-Encrypted: i=1; AL+hErEjX65P6J+MUC6SzRZSsq7bqdP8GfKzVJrB8w5PHiyWds95QW9cUNVlhOHQ9+aPdMYY+7TyZfYyyK6t8t0Qlz0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE32v5oeZWJE17GntzHf5ByksVMtf923q28Q39T1FBrglov1RL6
	geREM8Ha8egkEiWLNqgg7koAfUL80JDSR4fd6G/jQue3bgQo+df2SszW
X-Gm-Gg: AZFdTZc+dho34XNsgotcMGKhvyXS1ii7WMkOdKDRJz8ETjOt0jcJpBTTPvcwIgs9gYU
	1PyzWkLRRQAAjzyod/f3JesOcKWtmRYdKj/Wqdo5YTg1loCMbfFpeCUHXGByZUsLsAIlEjPoXab
	3KTFRthp6aXGoqvNb/htZwysXz42DzWagU+Qr0ClN3oiDwMb3AbT4BD9CJrhpJtORgd5fII22UL
	wiRBRUVa2j3ZlEV4bqaBv1y9mpQHtl/rRqzLZ56g4GGATWCT6es4gV/p5WdhQFqhASJkLAkON9X
	XtM/0fCYiokg4ygrJ6TpyvqQ+rtBaRwbcBOM741u76G8MowPDh1jSblq5Ms6Fejg/lGe/+BEw5O
	RyPncbXmPybFPP1fCVHsSMgPP2j5uIQRDY3wd4Dn2v0xrm+4lOA849rpCry8+oWGw+uubPj+YGk
	HfHPqatoedB9STsHb+vm8lPFRETv9IK4AetuKDqNr+bXhnHfE0xzeR1oME78Es/pLpU360zA3qf
	ZztkNhGhzKG3NBWTxcNKSLiz0dlOfHJua1El07olN3X5YDxwWBHIuTknXO+BAG2ko7hS5Ksnbaw
	Na2MfahpZdjGkByETJd6+TiXjXzMPpCLgdVZ6EXWUn1w2Gxr
X-Received: by 2002:a05:622a:1794:b0:560:856a:6bd6 with SMTP id d75a77b69052e-5608f4d7fc3mr109157391cf.46.1798062985730;
        Wed, 23 Dec 2026 13:56:25 -0800 (PST)
Received: from localhost ([2a03:2880:ff:46::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm127942411cf.2.2026.12.23.13.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:56:25 -0800 (PST)
Date: Wed, 23 Dec 2026 13:56:24 -0800
From: Bobby Eshleman <bobbyeshleman@gmail.com>
To: Stefano Garzarella <sgarzare@osdev.it>
Cc: Stefano Garzarella <sgarzare@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
	Donald Hunter <donald.hunter@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	George Zhang <georgezhang@vmware.com>,
	Andy King <acking@vmware.com>, Dmitry Torokhov <dtor@vmware.com>,
	Willem de Bruijn <willemb@google.com>,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org,
	sargun@sargun.me, jlinbox@meta.com
Subject: Re: [PATCH net-next v9 0/7] vsock: assign the guest vsock device to
 a network namespace
Message-ID: <ayxDiGC89y9PwsTo@devvm29614.prn0.facebook.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
 <ayV1d0rVxDGi1LX/@devvm29614.prn0.facebook.com>
 <ayW2bH0v6IQFuned@devvm29614.prn0.facebook.com>
 <ayjsifAxj3psIYX8@sgarzare-osdev>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayjsifAxj3psIYX8@sgarzare-osdev>

On Mon, Dec 21, 2026 at 10:13:47AM +0100, Stefano Garzarella wrote:
> On Fri, Dec 18, 2026 at 02:40:44PM -0800, Bobby Eshleman wrote:
> > On Fri, Dec 18, 2026 at 10:03:35AM -0800, Bobby Eshleman wrote:
> > > On Mon, Dec 14, 2026 at 07:20:54PM -0800, Bobby Eshleman wrote:
> > > > vsock network namespaces let a host put each VM in a namespace of its
> > > > own. A guest has no equivalent yet. It has a single G2H device that
> > > > cannot be assigned to a network namespace.
> > > >
> > > > This series lets a guest move that device into a network namespace. A
> > > > new generic netlink family, "vsock", supports the command
> > > > VSOCK_CMD_DEV_NETNS_SET which assigns the device to the namespace given
> > > > by fd or PID, or else to the namespace the request was sent from. The
> > > > namespace's existing ns_mode then decides who may use it: a "global"
> > > > namespace shares the device with every other global namespace, and a
> > > > "local" namespace keeps the host connection to itself. The device starts
> > > > out in the initial namespace, so until the command is issued global
> > > > namespaces see no change, and local namespaces still cannot use it.
> > > > There is no explicit unassign as assigning the device back to the
> > > > initial namespace is equivalent.
> > > >
> > > > The command requires CAP_NET_ADMIN in the initial user namespace, so
> > > > that an unprivileged user namespace cannot claim the device.
> > > >
> > > > Connections that can no longer reach the device after a move are reset,
> > > > so that a namespace which has lost access cannot keep using a socket it
> > > > opened while it still had access. They are reset the same way as when
> > > > the device is removed, so to the old namespace a move looks like an
> > > > unplug. The assignment holds a reference on the namespace, so deleting
> > > > that namespace does not move the device; only another assignment does.
> > > >
> > > > Because a move looks like an unplug, swept sockets share two known
> > > > issues with unplug and replug: connect() can fail with ECONNRESET and
> > > > leave the socket SS_CONNECTED, and shutdown() and credit updates can
> > > > still be sent once the device is reachable again. These will be
> > > > addressed in a separate series.
> > > >
> > > > A socket swept while connect() sleeps hits the same connect() vs reset
> > > > race as on unplug, which is fixed separately in net. This series builds
> > > > and applies without it:
> > > > https://lore.kernel.org/all/20261117-vsock-connect-close-v2-1-db5388323770@meta.com/
> > > >
> > > > Transports opt in through a new netns_assign_allow flag. Only
> > > > virtio-vsock sets it here, because it is the only guest transport
> > > > that I am able to test against.
> > > >
> > > > Based off of Stefano's original series:
> > > > https://lore.kernel.org/all/20200116172428.311437-1-sgarzare@redhat.com/
> > > >
> > > > Suggested-by: Stefano Garzarella <sgarzare@redhat.com>
> > > > Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/
> > > > Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> > > > ---
> > > 
> > > [...]
> > > 
> > > @Stefano, @Michal: do you want to give this version a look or do you
> > > want me to send out v10 with the Sashiko changes?
> 
> Really up to you. I'm off this week, but I'll try to provide some feedbacks
> if I can. That said, it's top priority for me next week to review this or
> v10.

Sounds like a plan. Looks like it'll be this one since I missed the
window.

I'll be off next week, so talk to you after the new year!

Happy holidays!

-Bobby
