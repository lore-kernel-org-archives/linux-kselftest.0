Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796713419;
	b=Rc/pbTc4iL9fgz/m5wmndMRwCadbxDmUBrPpFA9+pgHmZWYQQSqy59tyPRfsqhHowMTt
	 CyOT6TKUnyK6uzNQjNo//UHahNTI/ap53s3RwWa3SiTnCIcTuPVv8TBt7OIvsz9SDHOow
	 GwYmDB5eSr+1gqvxZqlX8wxG6LjGEoVp4z8wRa3BzK+MnbrPTYquNkrIRCVUYtfRIg++q
	 W326UGeBNUuSlM495gt1ZV2EBMe8XiEO/QgyZqOTv6I3bK3uLIKKIUjnsPmxQeSAmVm7u
	 o4n7hOJ8vO+iBeyu+7LQZrij7kQJQsQiONVH3MgJ0xySO6fnZHAgW8eMO2HpoaU2DUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
	b=L8b/3lpRwBDcuCIXONJEur+rlCzLGFSlIfHk9e5spA0wpA8koXQ05mHzWe8/gmuFCRHX
	 R4WnDzqof/DiIuq/w12B8h/Gg4X5F6R6KCcza1JaPxHEEhvSgXVAckHJM7BAVSnpbCQi8
	 VYs44IVDaooHT2PFAe/asufDJ/HctfR1sHInQIEOFITEAzhWB3VBtictM7RRb4V9llpY/
	 ZsFPPT+Ty9cXXzW5iXcxGGbkQnf1dS7ckanYetyOoz0clrMICBDc3/ycIw7Hp+xt2eYaK
	 7qkgDMrscLkhLY3jSgfOi5b83ykmimGkKQGEI+stWQRYEdSJHcMgKt0QiWQJ8Qp/HTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbefjB+S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB62606A31D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 07:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACB62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbefjB+S
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-99c042cee7dso2324248241.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 23:03:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796713418; cv=none;
        d=google.com; s=arc-20260327;
        b=Vhix0pta5oEf+vNcTFJGsoeUM+wPx0C8Zd7qlyBJnheE/R3ErQG9XAoSsUxNTSQ6Yq
         5mUUH7myfNnwEPxVl2X99AyXhuQJfldf6DnEh2ibRJcDRFs+gIGs20vxgVbolsoPoQQR
         PFZAtj8WSk6ojU3N/Uc6K2ormj/ESkhkDP2oWuXW6fMTshOUq2ALxyO6JFO/Nby/aSr3
         kgt39MfnPObfgkjP3kyVZZ/CG8ZVMgOnezraui9eclgNvb+hRyTinc/iAeeDbYz5awbc
         pcKYm6qPbPBwGiXU5Xam+gXXKMcE5QCrHtteFUEZeRlyVAtd0OBGtXXhNroRs6YU8TU7
         x4Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        fh=tv6ebPCBfVhIpkdQ7vHSVXkVk9zgFSw/mggHRbuQYfI=;
        b=rJ6PYCVbcja0jb0pBTG8Hk4UjEx0tTctsKpf3eHOCDhuCDXKtKU5MdIQik5VinVNsW
         kFJw/1CrgzsFHWd7z7PkWpLHN/stUADs0XT2BOYIjAHGavZWKjN2kvDroS03EQaSS/Tz
         qR/ZnElr+Zvs7qaFcVfFVdwxa4cAAmdrigNw36qHdSgd96Ugj+hLF82jgvEAXWGM/H0J
         yXtth9ZVWlXDCg0s54Q9UVQ9aJ/a437y3gn2ifs/ocPDBvfxJZLGLu3wUxfHZ0G20s85
         hRJ9M/ap04J8ZROEECkMnFDKd9pGtJjruImrTcQvGPJhEjpeezzGzrNsNTWpnyjXo0JP
         DheQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796713418; x=1797318218; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        b=nbefjB+SbDOT1GAmfYL2m7oGMDrGdJGistV88WO1ImrTKFDxnMkt1nZKhPTIdyjZ0P
         V312djjVarGUHXCZSvRG1CALPVCCMAZ8sbJ/2p8cu+LPxI6ewKiAnW+wMUcWQ4lrPOTp
         UYFBwYVYLR1jq6A6yIyE+wZA8oxbAjd7jNC3kVQjjrtec8OZQPeyi+rUn6XVJOyLxDk+
         DMjrhIaMO2yGVDecL3zvuko993n+VEAymGzRFkwtRAR+mOVins3bMZD+Cg/tjGeZcAcg
         g0Gq4tnG118TJUMb7h4u+kmXqxv8JkYqP6FJ7KyJSgBZ4fvx3ugAqzg7IWxsMMJKI+dD
         yKgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713418; x=1797318218;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        b=tjlhMUTTDVHbrWowCJUGBdZ+h7zew+fqT7hInw9MX5hj92XGEqtlLAz9dBlbBY1gxT
         uDpyqJU/sjtNRY33anlnH2D5Ox8IP2dKstAN7+H1E5+v5sp2Ir2BzMih+CnjLsBqde5E
         R1PXmzSbmdlU3w+g7ZMiICz5NPZLSNJQUF37D4xEsKBOZAYMtkpRpaMybPE3OcCZY+QS
         FLi0SMK6YvaK8IuSxvrN1n0Q8a52GKcUUZfU8rEbdmexSm/+xh5AzRyYvknVLoSaXcYH
         lB0O3YmCwmK3SUI/XLI9rJNOZRHcioE/WFlOJqzmIHaBR9iXhnkFqNa74Wm7xocrkSpF
         UrFg==
X-Forwarded-Encrypted: i=1; AL+hErH6olA84nzyAZoCKWGAIL5ujXBg7KgBGezhUVMiH9xxphNutWvb/kuE98MufxT/xaR7PdeMHWtymyaCbkKUWmE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQBmTT3n+26UsTCmzgWZoUlFZJapvFyyEvYaatpGb8NvaLJCrT
	NDuhweS4RqfXGLQnbgmVbSGIyNZEwI9xrHzl9jaMca7DkFo6pZnhGuY/zd25G4wTqC3UVPFEdxw
	uD79Jm18pIpm/HbH2hmZ6FV/Qe4d4g00=
X-Gm-Gg: AZFdTZehZRcR2+GFTGbfbDJDXpBVAAIElAjHj6LB0CTXbNuZon+ROCVRtnUsLkvpE+n
	0qDsZADxdYauqRx+60Fhlhj4JwypDqyWelJ3uS/YgCiF1T0thiMz1yeus+vyuiogGWzwDTlesNG
	34xb5uFsAcfBfmk4f1JyEACAkwNklrru9+qrfvr/ZGJhNRYAEw7W0GpU/VeBEp+tvVVi8bx0vKY
	GW5He6yVY2fCn1jPD+6CHqZO05zlqkr0sqGqXJ8ssDse80OsWDbNe4AfjmvUzXQVfw3esxtGgFb
	6hdAt6GbT5/VLf2lETB9A/Aw9/f16UFVQxGmDust8b/LjOnGkWs02ijMQ+DLiPmeKcRgNGuPOzv
	KtQQ65bYCHFfAalTn92GxdRMrV3rTeIAkBOLyy4uw8rRhuGlGKxlKdK8/Dqjm/UrUG6ZX1rkhq/
	ceEg+eGAgHvDzMNm+uUCBrfO1BLqn3ox1IeDo9uspNJCjBQtgpi6R8kjhZ+mOQCqL6nrDNN8ul/
	n8LrrP0g8TYUzHGn/Dx0uaQ4QsyT6U=
X-Received: by 2002:a05:6102:54a4:b0:7db:385e:c68 with SMTP id
 ada2fe7eead31-7db385e1d2cmr822749137.14.1796713417681; Mon, 07 Dec 2026
 23:03:37 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <2026120809-stubble-disloyal-f8c7@gregkh> <CADvTj4odCeG-yxyxJahkLQ6wR0BjjE8RaZF8We1XuwHTRopOUw@mail.gmail.com>
 <2026120814-veggie-reactor-9c49@gregkh>
In-Reply-To: <2026120814-veggie-reactor-9c49@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 8 Dec 2026 00:03:26 -0700
X-Gm-Features: Aa3M54oUYgZuaYtmj9qcZXZtHJA4XHDmDNx8eNd_8LyK-IfozMxlaP01DjuNB3E
Message-ID: <CADvTj4ohVR6ZLnJobKhv8uCP7b18o2oPVN+RF5FveaDG=4veqg@mail.gmail.com>
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jens Axboe <axboe@kernel.dk>, Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, David Heidelberg <david@ixit.cz>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, linux-bluetooth@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-ppp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-serial@vger.kernel.org, 
	oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:43=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Mon, Dec 07, 2026 at 11:30:35PM -0700, James Hilliard wrote:
> > On Mon, Dec 7, 2026 at 11:13=E2=80=AFPM Greg Kroah-Hartman
> > <gregkh@linuxfoundation.org> wrote:
> > >
> > > On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> > > > Hi,
> > > >
> > > > ttys have no way of being told that a single read or write shouldn'=
t
> > > > block. IOCB_NOWAIT is never looked at, and the files don't set
> > > > FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO =
to
> > > > io-wq or issues it inline once poll says the tty is ready, where it=
 can
> > > > then sleep in io_uring_enter().
> > > >
> > > > Patches 1-2 are prep. The line discipline read and write ops get th=
e
> > > > kiocb rather than the file, and the read op becomes an iov_iter bas=
ed
> > > > one, which gets rid of the 64 byte bounce loop and the cookie
> > > > continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hd=
lc
> > > > and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> > > > FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() fro=
m
> > > > failing a nowait write with -EINTR because io_uring task work is
> > > > pending, and patch 6 adds a selftest for the io_uring case.
> > > >
> > > > One behavior change to note from patch 2: with VMIN above 64, a
> > > > non-canonical read no longer returns after the first 64 bytes.
> > >
> > > So the goal here is to use io_uring for tty connections?  While that =
is
> > > cool, who actually needs this?  Are people doing lots of tty connecti=
ons
> > > that they care about the overhead of a normal read/write?
> >
> > We run systems with configurations such as 3 uarts running at 12M baud.
> >
> > Would this help with that sort of use case?
>
> Are you seeing latencies or problems running at that rate today?  That
> doesn't seem very "high speed" compared to storage i/o rates these days.

I'm not sure about latency since our use case is not particularly latency
sensitive in general, however we have seen a lot of issues with RX buffer
overruns that are non-trivial to handle due to the relatively high RX rates=
.

We're trying to move to DMA driven RX but I haven't come up with a
reliable way to do that since the DMA engine on our SoC appears to
require dynamic descriptor resizing to handle more than 1 UART at
12M baud.

This is tricky since our sunxi h616's dmaengine can stall with DMA
descriptors above size 1 if say there's only 1 byte received over uart
before a response is expected. The issue is that the dmaengine's speed
limits are tied more with descriptor count than bytes being transferred
so we need to dynamically scale the descriptor size up when the FIFO's
have a substantial backlog. I've prototyped something along these lines
but have not managed to make it fully reliable.

Not to mention it's way too easy to run into interrupt storms as well so
a hybrid irq poll strategy also seems to be needed to deal with that.

I'm not sure if this is the best way of handling this but I've essentially
tried using FIFO threshold triggered interrupts to dynamically resize
dma descriptors, this kind of works but the logic is super complicated.

I did find a ton of UART bugs in the process of trying to make this work
reliably so I've been sending in patches fixing those initially.

>
> thanks,
>
> greg k-h
