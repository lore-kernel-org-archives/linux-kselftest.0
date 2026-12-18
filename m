Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629077;
	b=uUMP3V2tLmD14UxpuCoa7dTy4QUka3IK4kqyFv7NYhzCES/55xqLnzm8ouWtpVTz3FP2
	 Gw7PPtunBsJ9L1JsH4Z8p6jcufGo+fnfbyjHGW6G5C5AP3SKTr9FiSXopAsKgskRUI//W
	 BrRnxvpDnXP2KVxvI3izvKmUTcsCgpKWQGc9iVYLr0xjpHmavvDbt5C55HsuKSSwqHk+l
	 +QSZ3WPC4CKE1xOTQBYUmzTJED3poydQn8Y8w4kHB0gyKOwhfQJW0Ef5j7eVkwujq4wAb
	 jarJGv1JOxD3JEny8ckXPao2BE9l5JHsHnscG6DJTn9vioQ9VFEjw5mmLuA+TE73NCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
	b=IzCoFOIUTThxgmkuU2GDlmgRosGopM2vIVPqQHvCXNsfbLeZS+KjnlJPhzTphUMVytW9
	 OhbIeVYrE3Z0LYX6QdBSA2dcj3tWlRhRVGMjpRGPRcjfD5kRLv9pG2rtGd5wlGyY2t1T2
	 ED5e7BmY/4zcSUR2ImctGr6BIDaH9pic+SLWcXaAb5bIjeSM3j6NJPfKXXyD/9IU8xkuD
	 QZGzRkAxMJZpb/Ah8DLzbZ9fefThcHUfVgHOKHGTRw+EJA93x5EE5cvFK0cEdqBhn6Cn3
	 MbTB2ijHWYnmLlu0sSH57e9iCNFP0fgCGe8eSu+p0sFFlGo4xAuXcRi1sXAUY2+zQYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=R3ZVvfnz;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660C4606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 21:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 660C4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=R3ZVvfnz
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso3390634a12.1
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 13:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797629075; x=1798233875; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=R3ZVvfnzO8qAdsDwYtQLOCKmepXLXuxppSujctg9C2vt4l+RGKkWKcx7DGZky1Vyk+
         u479fpcylMFOePyYaL6ouwEF5J+v5Fjk3tQBVrF8DjtmDSc9laUlrzMi8qaDPx3CK6N3
         C3q9gu/JyrmCa4n1iMTu5DA09mbMC3a97kAT0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629075; x=1798233875;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=hefVLiiFvJSuGFCPxrIEQY+3MOBJyvkGQA+b9Ih9EWDJ3hS4XW9zQz8mmRBuTLwpaq
         3vLtDYhIwvsc3VjUVm/C4KaUX74rzDOdN/ra5NBUGSDYQke5ajm7xBYrlIzH4k1imC8+
         zV/OKPHI42To8XZHJ+FEcjvCqOX9EbPJYdZwPO6Ycun6G7WwhtbjwIapMRA5+su+So1t
         sZMljISXVCvs7lVyOijHE939cOV1qO+KZefkSx6hF40BtQEWD5YN7KnEevSetQvD/zHS
         a5j9vHHLtrX4f1ZQl2hm5mFcl49qofzspywefxS8Wn1zh+UUPH4GrYI0qfSL9myP1ar0
         r5Fg==
X-Forwarded-Encrypted: i=1; AL+hErH4aDgu+gyoGHhi+zubRwW5jcvANSjKEZ5ElaIZFXGbdi5zq0N3FNPUB+aKKG6KvS+H8e06Wr5NpmYLXFeXiwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7mX/TU3U3XTnf4XXwljzxfhObR4jYmZyMlejyhYwQFlf8Rqyq
	sbDsGDLc1334LWNC1Cr76cewGs3UD3Ac68AkBkwUvRyn5bCHi2Xo17e5NMXn0zHFO0asoPF+BS+
	BKEMscAo=
X-Gm-Gg: AZFdTZc0cB7wrV4LiiBkM7wEcJHrq/J0u4kJfmWgtFM11tsVW1J2NH+/pO3q9KuGbzy
	g1zUk+tMfNqDAcDakvh7isWL6UYDTRkW/m7u4hNh3yg2X/AOy/NViwZc1f6+0mS73NlP2V+KGLs
	hI8a1A1drDH2iHxUx/wwGCl+2U3OqATlZNgGhQdzRidgDiNUh7H1kvSNV9k6Ygb3aU8ZkjTzMvF
	26pQ6EjHI+0taZzvJQMYK6vLl0zIMHAUTbv0VM6TGI8NGRsMIJdyvQFQP2ZpacolkMqfXIN1aHk
	ObL061mfwFfoI9FGbgCA8wIU22egSLCQWJmb86m5CPIYk+J+7ngcn8s5pwodtexQCKQVi7W9SFy
	n5NduHQ0KoD9d8glcrt0qB2XEueIe15uZUf8cgfgljxgNfQImbjTrBLAnajZiNy1agePEbcUT7S
	KWAOte2Vw1NlrfZS1ODgRDx0XnWCwA8Mx2L61TWTbzOboy+9Vk3hi0DXEHTKKgrDTmnIGbmsbCC
	vweStCc35IRpt03A9gd/9r+Wp1ZXRp9EfUf8C2d/QvUmHLKK4dkMxV5DZpQ1S4CZRji/f+23in0
	KOmuf4YCXnLYGAq51ysqVfQJvaV0fwWhInOEllCf9Cnq9If+vmT9dVmlYjsqbxwBctlKxORwuBv
	r+jwGQwAZmcQMXYW8XY8Q4a9F
X-Received: by 2002:a05:6938:a088:10b0:c59:90ca:8a65 with SMTP id a640c23a62f3a-c5990ca8e93mr72175266b.12.1797629074674;
        Fri, 18 Dec 2026 13:24:34 -0800 (PST)
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com. [209.85.218.42])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm294384466b.12.2026.12.18.13.24.33
        for <linux-kselftest@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:24:34 -0800 (PST)
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c516a192844so356939466b.1
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 13:24:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHTHzwB4xJHQTD5gVR5Uw19MDIcc7Busl6TcR1eZlWzkuZc+lUmrYFL4HVqBmhLyqBJopf8YNMLbmKwJStWLUw=@vger.kernel.org
X-Received: by 2002:a17:907:6611:b0:c55:8f4d:238a with SMTP id
 a640c23a62f3a-c56bfb6d884mr301170766b.20.1797629073768; Fri, 18 Dec 2026
 13:24:33 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:24:16 -0800
X-Gmail-Original-Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
X-Gm-Features: Aa3M54oq-DiUr7NryTE_EqPtk81NjhyN9a2Qm-RbfbKQCzHEVkyxFz70_Zha22o
Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/83] pipe: don't sleep with the pipe locked
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	stable@vger.kernel.org, syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com, 
	=?UTF-8?Q?Ahelenia_Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>, 
	Kir Kolyshkin <kolyshkin@gmail.com>, syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:19, Christian Brauner <brauner@kernel.org> wrote:
>
> But anyway, I'm really done burning my fingers on this and I think it's
> at least worth throwing it out there.

Me likey.

I noticed one small oddity, but even that was minimal. I obviously
like the pipe lock being a spinlock (as discussed earlier), and that
nicely cleans up the watch_queue side too.

So I'm all for this.

            Linus
