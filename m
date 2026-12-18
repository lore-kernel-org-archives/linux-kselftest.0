Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797633652;
	b=zPbSrlni3EMAAIJsWhwwHsRsifNeeuuih3Iiq4IJN18vyrq4E4F5cfHAihbl1pS0PMC7
	 A7jBnRGU92iJNa/wv4o7eRxwVC5Q2dQ1mxn5gbq6/JZdy/HrPE0tVnnV/AhWF+GOL0zmx
	 LIBP6frSVszD4xQ9zDnOfm8N9CaotGFV7F/r5bIhi+e5SqcKfL671bQ8YuFyORrs7fAWN
	 5P135IE2aYzBUl8j1u8YFLPI2PYKbwPfVvwoM+6c3SSaJvC6A4tFoc9q4h5pcLvELXsLr
	 aLnYAR88FVuK0ZYoZ7unICXO3/pBLXdkOXUxQlBSvxBXW7UnXuflHjbDEN2wvIvNiiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JIf2pgSQIyKYeU2D/dJluOIpiSmOqBw9pTbHipfgWdU=;
	b=zHWvWOg7dbAhoLvcGaJGINObtxM7PPQVl40gxCrVYRKxgIgosuG4PIzdNw3vTKF6BtXN
	 Cn3bd72J7T85eOxM+SvbzUCpzAgDbd8i6bAfAGgKA46u6fFQVRIrBn3iFtAy6FayNJV8Z
	 6dM4GgTZFykiEd4cVRicXcccppulr30Ksk+Td+32wU9QtAjboZFaQd2kvNOXaHeu71W8a
	 U5Htil9Iya7iN5PYoYNoxA/AW63SNLX2ar0qqx5h/YKhuwo77RnPRL5LzII5MbGdfkx4U
	 4yPg6rpm3e6trMXW8Wg0TXwXsUsic62RTy210SE8oHSjb0GSexRxDBPSf1pVB/VFOWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFq3eou6;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A25E3606A332
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 22:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A25E3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFq3eou6
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5430f70c827so25180671cf.2
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 14:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797633650; x=1798238450; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JIf2pgSQIyKYeU2D/dJluOIpiSmOqBw9pTbHipfgWdU=;
        b=XFq3eou6BspdBYWtHlcNY3YThB+ZZdWf30KYSd2aS/qck/aV4y3kR/VC16zoFSRXlC
         ZoiZ73ELGud2gT2z97GmIwnB6CYf/oZ7ieNheVKiajdJrsoQitoDnwKjqBf6sp0m/xt3
         vrHj+DIpoQskJV4mYZ2pCPn71jsf5Y9tubFuOYKP/N0NqaFN90zYvNbb8+SRhnpP/tuV
         gXalAdff2UlwU3irDKZo/a8RUpK4jlp16l+5d7ZSmbeOrzHrY3uOIG0NII6OmVYgdcw/
         ImI+IN7aCaozhsTu2YFEcI3nCV539YjIYAQfVMMwFLmCkwcCLJWvNxEZBrnm6QDj8VG+
         /KGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797633650; x=1798238450;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JIf2pgSQIyKYeU2D/dJluOIpiSmOqBw9pTbHipfgWdU=;
        b=YhPwdgjFa8OU1XFFOTPBMJ3LvEHdK7J+iotCMDhTOHKvK9dZGW6p80Ruu302UouJVJ
         4Bz6u5ZQCL8qWgPc7lxLeuyMj314Nlls73ttUJvjsXP9TQFzxZ0JMQuLGbvpLk49g6at
         BqO18HaYJRBcZjsDYJA39nz4aCdC/nLFcLJMKK8OEZXgah9ilIpIt99c/N9K9urlpTUn
         yEr5V9zzRPWrqJUBCoAAMQuT6mDBU2OQwG80KKQxY2e6XpU7DyAbHvWi7Rv2LfBhzg6v
         R2u3eOH9ohM3jc2UtNbGA8J5o8XoZpw43vaTwl7qdSN0dpeh6cZ5bc9kVaHlyN2Adwgv
         tc/A==
X-Forwarded-Encrypted: i=1; AL+hErEZHsajXKSMx0NJzJmTSB5uN5wpW9P8URKMlZfONFd2kq+MxMQggxZCIPbqE1giNzKNvFxm4B1DQ911fHuffAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9p91dXNmV36zDcNkSGaLlkxdtIrdtTNGCaaaRRUQ448gssTvL
	6ghCvGxyAiZzy8EVRJrqo8gIrILCsCNVDWwQOar5N2J0TTPNTLBbydxX
X-Gm-Gg: AZFdTZeulsAZB35uf0hqD3N8EMh9sMmCLO3CsTcbIRMy2FXQCWtkYY2ktELPC5aWyBL
	7mSMmpNPXUBnv1uXo7zGGvuoZPcwJOA4Sywrgg1q/fHk+yXEHod2Pl7bbCSemDotkeCpoYdaXfz
	b7gH+3q8QW4x6OAGws6MLHaJ+hFKMmLN5LSx4JrzAqyDxRzVySplhjlqPaqSONPUvY6R+BFQ2cS
	lEz3kpgw4aB9A2fdRcwNUoJ+H7W/VxkIHL1OfJA3ysaLqls38SHKbzAOcZ6Yq5+3+/BMxeDw5Nl
	FvC3LN+Q05U7FKAd5/FIRrOeWlNNWKbXVV6Tj+ja3L7WtzcdlAZWNxG7wMrQB/DDHg/HXdeW5XF
	ERZk1WovKJaaGe26mlB9lvrs2psbwx0SkWQ/x6I2m2VUNHQUa7RD1Bbh/7rLJdU/VyKGwiGU4Fj
	y7XzYCxLqLwLJl49TpCFF+RiWtw//YIYTE6j2JzPlrB1/RqXUBNi8osJ91UxWVmolz4fmTrI6+b
	tPt+gU3iAP7ksDWakmutZsy4yrIRSWwZ/XmQCjn+DBaflnjSDAy78Lx0NERCRHaJ2+LBuJaIAT5
	8xXboj7fLrZFJgzF2OsoVxxl1ILsdadcjMAAMzUCzAOQKw==
X-Received: by 2002:ac8:5f8d:0:b0:55d:3122:d2d2 with SMTP id d75a77b69052e-560508e93admr122484731cf.2.1797633650436;
        Fri, 18 Dec 2026 14:40:50 -0800 (PST)
Received: from localhost ([2a03:2880:ff:4::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0e58c2sm79716401cf.28.2026.12.18.14.40.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:40:50 -0800 (PST)
Date: Fri, 18 Dec 2026 14:40:44 -0800
From: Bobby Eshleman <bobbyeshleman@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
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
	Willem de Bruijn <willemb@google.com>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org,
	sargun@sargun.me, jlinbox@meta.com, sgarzare@osdev.it
Subject: Re: [PATCH net-next v9 0/7] vsock: assign the guest vsock device to
 a network namespace
Message-ID: <ayW2bH0v6IQFuned@devvm29614.prn0.facebook.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
 <ayV1d0rVxDGi1LX/@devvm29614.prn0.facebook.com>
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
In-Reply-To: <ayV1d0rVxDGi1LX/@devvm29614.prn0.facebook.com>

On Fri, Dec 18, 2026 at 10:03:35AM -0800, Bobby Eshleman wrote:
> On Mon, Dec 14, 2026 at 07:20:54PM -0800, Bobby Eshleman wrote:
> > vsock network namespaces let a host put each VM in a namespace of its
> > own. A guest has no equivalent yet. It has a single G2H device that
> > cannot be assigned to a network namespace.
> > 
> > This series lets a guest move that device into a network namespace. A
> > new generic netlink family, "vsock", supports the command
> > VSOCK_CMD_DEV_NETNS_SET which assigns the device to the namespace given
> > by fd or PID, or else to the namespace the request was sent from. The
> > namespace's existing ns_mode then decides who may use it: a "global"
> > namespace shares the device with every other global namespace, and a
> > "local" namespace keeps the host connection to itself. The device starts
> > out in the initial namespace, so until the command is issued global
> > namespaces see no change, and local namespaces still cannot use it.
> > There is no explicit unassign as assigning the device back to the
> > initial namespace is equivalent.
> > 
> > The command requires CAP_NET_ADMIN in the initial user namespace, so
> > that an unprivileged user namespace cannot claim the device.
> > 
> > Connections that can no longer reach the device after a move are reset,
> > so that a namespace which has lost access cannot keep using a socket it
> > opened while it still had access. They are reset the same way as when
> > the device is removed, so to the old namespace a move looks like an
> > unplug. The assignment holds a reference on the namespace, so deleting
> > that namespace does not move the device; only another assignment does.
> > 
> > Because a move looks like an unplug, swept sockets share two known
> > issues with unplug and replug: connect() can fail with ECONNRESET and
> > leave the socket SS_CONNECTED, and shutdown() and credit updates can
> > still be sent once the device is reachable again. These will be
> > addressed in a separate series.
> > 
> > A socket swept while connect() sleeps hits the same connect() vs reset
> > race as on unplug, which is fixed separately in net. This series builds
> > and applies without it:
> > https://lore.kernel.org/all/20261117-vsock-connect-close-v2-1-db5388323770@meta.com/
> > 
> > Transports opt in through a new netns_assign_allow flag. Only
> > virtio-vsock sets it here, because it is the only guest transport
> > that I am able to test against.
> > 
> > Based off of Stefano's original series:
> > https://lore.kernel.org/all/20200116172428.311437-1-sgarzare@redhat.com/
> > 
> > Suggested-by: Stefano Garzarella <sgarzare@redhat.com>
> > Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/
> > Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> > ---
> 
> [...]
> 
> @Stefano, @Michal: do you want to give this version a look or do you
> want me to send out v10 with the Sashiko changes?
> 
> The only kernel change in v10 will be the tap device net (pick
> sock_net() for tx, the device's net for rx).
> 
> The rest is other odds and ends in vmtest.sh.
> 
> Best,
> Bobby

CC'ing Stefano's new email.
