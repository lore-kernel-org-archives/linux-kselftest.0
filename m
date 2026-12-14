Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248873;
	b=kgwNT71aJ1SxTNiQFRCZYgug/bXHyke0oB3hoDfeM9pUAkP39i1pxJmn2qivyx8x0Rvr
	 0PitHhvvE1GbigDpRP1teoehsOQpXD3MmiCUZrcTeCBPXxT0ETDrLQ0/KX3YNUf0a2S7x
	 0VhNa/6Rw3QpNk6T5lP6oftYTedNBfBsWviWsatPufnXoNqVsqPxnxgKC2kKQEJ+GJYa1
	 vqzdZ/SzzPa+sLaHMEBnk+d2KnaOUXNquyuWsayuNI5VRjTt6vxg54kOr4OqQmczJPqDv
	 ADwgqzn+CAd+ATxX6cKuJRPuPoyGp5IEwlocwBDLeCQN2Yh2j1PKbtg+Pq16Tx5F6Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=T9a4XWgHn2zAuxCxx6cPtb6Vu8hsbODU5QhccXF5fV4=;
	b=qAiytMGesU7xfQGUR7FBJRLYRZilmgplLfy1DMxso/ORQ6yO7G5VLeB2asS1N9zMawZ1
	 uZ/xtmp2jKTaPvt7sLaHOAjYR0zQzaqbAmoN+EXWyPfs4dDGPogDQZcLClDBT0AbBR3O6
	 m76uqNcxh3okrRyfgfCKQgUkt5Ulvh6urYgsng/IGz6oS0wwyqqQwoEO5smGsz2hZ9TaY
	 uZN0M2EkfSlW8R7cDyQMGWMfnspYpL+uDDV5Czt8k7pIfFJySKSYX8Mhs2NnamMoXs8Wj
	 WBJpQpqgN47p7R8fLT7jEPuNpN71iSrlzB1NE5MrC8aehii+vcJXLJvdmx+WfsDFQag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=imNbSL5h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676A2606A31D
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 11:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 676A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=imNbSL5h
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f9938cso2223747c88.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 03:47:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797248872; cv=none;
        d=google.com; s=arc-20260327;
        b=ZHQ5+Ra1mYXLs0+b/XbkeYR88I5BUFAHpX0YqSZPa3KMPglinZlc/21UErwwuwEBYx
         KzJq+MXbA0Bt7OOj8bsdFMygtuDDR47h6hXxco6BUPnfWYk7o4O5eXQrI+ox5t7UAt9Y
         t1i4kQMUo+waZLu1EMsIS8wVKouAj9lpriM/ENLw49VUyzw4KSIVvS/Z5f3WE+mgCkMk
         0GXwdLqVU9DVwQ0zwyFB/8n7ZwS/PwhM7ImbK8g3mqIUCNrBrqF2csD5T8S7xJTEPpYj
         1IVTbgiurh3k01omJCEwFs7SLy5q9aK/27cbZQ+RPt6loMgV75rYjU5sWW1A5tHOmUgA
         l+iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=T9a4XWgHn2zAuxCxx6cPtb6Vu8hsbODU5QhccXF5fV4=;
        fh=Uwg4gQYvkL9eXUrwwRPoTkSTxQJnnW6Zk67mXpunQew=;
        b=rEhJyLfV9nWd9gMhJXXrEOz+Kyjj6f9ov5mksF+H6s551vT+bTJtxmWp6yvvF0W6qw
         CEj3CrWiblAoI4LRsaW0FZqZc6iZgydquKeVplv+tMbA3Yq0C0BI+HyRewFUVdRmrQ7O
         r23Ddg461sw5SQICMG0L1vjzIhg7/F+1eG8Hd0aj4upxae8pZzJYiaJjAJ79qkipZ6wK
         P9iQjkSPT1BcD1a4PB50rxNuK/ZOoFfWW1MQBzeWgYvBzPjrcIu/xeRkn7XYZotHmFUQ
         JveXWCivDRc6WFbuVUs7CB23yhJ1YpikOeYx/UTrH7pZqd2wFZHK0KwFE3AJ+58+b0Zs
         HHaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797248872; x=1797853672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T9a4XWgHn2zAuxCxx6cPtb6Vu8hsbODU5QhccXF5fV4=;
        b=imNbSL5hXnfy7XQxgP55jItRr5NNNa3IoLlzIvcKg4UK1L4txB4rtJDh3am0Z0boRT
         QxL3ONMTqA8zRt0Eavm5hrhTzoCGRIjiam+/itcZf8oGZZEz1aGdZMEKXGNZwglV5Z+F
         l9O6M1P8ZjxCLNosG1pYyKhCYIXMXZI6UnLfO0xs3WVbAycYq6JSuG3CgW6p/ou/UFrH
         kbjQOGxWt/j0f659beZRf7CkjpRrn2u8OdhCqjypNacCVGneih+fmn/RNrDm6OI4XLc6
         bXCqtxLF4HWgiHvYXa/e/HwYtO1FFqC4GemZn0KjOpT8DFuw4krrwTyKfvdl/J0yWPa1
         U1hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248872; x=1797853672;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T9a4XWgHn2zAuxCxx6cPtb6Vu8hsbODU5QhccXF5fV4=;
        b=eVkuyPBEBnpwS23LQbkRGy2snrgZUINFXf+wHD4rSAVMf8sU335Z5ugT4hBo9BH72Y
         nrBe+rKo2KOxaq/gSiJdNgJnCNDoEUflOxQFa9QY+U6GaN+jzkRN/ldxk935eltmv3Nn
         3A57YeB3uwNl7xMgjbICpuhwmXnf16X8CyASbjY1jzD0gEP8kY0XzPMcJb35WhCNjyf3
         Oav1sHOOu0l4k0KZx9X5mGrRTWO1T9X8QWAO0MHxRE3oUolclUDtla1AKLjlwlXDES4F
         ZAyBQMJU8+/vdHHdt6L7NFFbvULV8D+20fbaWqLRTeINLqluHO7mkLi65m5tHvx83xkP
         hE+Q==
X-Forwarded-Encrypted: i=1; AL+hErF8AYbydycX+sXuH4sZnAJSoqwmPrCz32zoByW2EOuahpVxYPMOgfccnA1sDh97eMnB6tDELWStFtAtPpK/H5A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+K/OfH13I93O09bnH/t1zYxb13hRHoH+eRrKsaD1q9zaQAbkBp
	JYQcB73FkjvJFId2cO85i/c5/qZ9RbTmGZGc+1LNPr6HkjWck1hwDhOYVcz2UdbJb4dOpuRVuOS
	08DLmlyUJvlWF9UGls/P8Z50J1/3VTogtoY5Ji0FIHIxZ+S6/YybWuD7H
X-Gm-Gg: AZFdTZe84emIxrLr9jEFME9VDs7b2V8aWjYsgI/rdno0pNAW19xr5+KmYhE7KSnyFvS
	2dTpRKnzR5QJ2PJYTLzpqFfedxnAr0FyyX6ZPG4KBgwCAS5RQv/7y2gbv5gkfOXO5Zjs5djqDbC
	tKkDHcpy0YE5D8WakkGGX1sBzzspTzrGzgz+LF5FkNRx4GmGYqPozfzgGgo08iQMZd7fOl50hZ9
	L08PX37mVW0KUx2N9GKALCWrWCnU1QD5S6bMVo+iHH4aWH8FTYThv9x1uSiHvIudRW5gpTYxcoJ
	UZHsOVktdVAsD4eDgkHagqGGcgVGCZsnP0VAHiejCBLXEkYoyQtzkpEkRPt6kLcj+dhpdYWo4EK
	rrDjTtCEUx2xan0PN6OZ4581CxCH7xMSVTd8oD30kvpf0hHm9ayR8/qisonTb1XCaCkWUWeT1nP
	VePWwgHxJZS8y8MBxTMWGXWwfI6Q+QVz7C85bmzC3Tzrw2zdCVh/XaVCkeB3srNvmvD1GO0DM=
X-Received: by 2002:a05:7023:c9dc:20b0:15e:9126:c60f with SMTP id
 a92af1059eb24-1b621b8f8c6mr5107055c88.29.1797248871832; Mon, 14 Dec 2026
 03:47:51 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-tls-rxlist-rmem-v5-1-eae844a31dff@certik.com> <c430ccf4-f8e5-4994-a49d-4536b8b5384c@kernel.org>
In-Reply-To: <c430ccf4-f8e5-4994-a49d-4536b8b5384c@kernel.org>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Mon, 14 Dec 2026 03:47:37 -0800
X-Gm-Features: Aa3M54orW6iQj-rhcqjnXdXrSZvaUbbMzMQ1rSebZDnj1hJAeWEcH77hR_104QE
Message-ID: <CAAVpQUCOxsSQNjsBVkK9LfeyRavNPSVvAdGv2DfTHoi_c1bxtw@mail.gmail.com>
Subject: Re: [PATCH net v5] tls: charge decrypted records held on rx_list to
 the socket
To: Dickson Wu <dickson.wu@certik.com>
Cc: Matthieu Baerts <matttbe@kernel.org>, netdev@vger.kernel.org, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>, 
	Sabrina Dubroca <sd@queasysnail.net>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Neal Cardwell <ncardwell@google.com>, Vakul Garg <vakul.garg@nxp.com>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

-security

On Mon, Dec 14, 2026 at 1:54=E2=80=AFAM Matthieu Baerts <matttbe@kernel.org=
> wrote:
>
> Hi Dickson Wu,
>
> On 11/12/2026 20:07, Dickson Wu via B4 Relay wrote:
> > From: Dickson Wu <dickson.wu@certik.com>
> >
> > MSG_PEEK can leave decrypted records on rx_list after TLS has consumed
> > their encrypted TCP skbs. The cleartext skbs have no socket owner, so
> > the memory they hold is not charged to the socket, the TCP memory
> > counters or the reader's memcg. A single peek with a large length keeps
> > decrypting and pinning records while TCP reopens the window for more,
> > which can drive a global OOM that kills processes in other cgroups.
>
> (...)
>
> >  tools/testing/selftests/net/tls.c | 100 ++++++++++++++++++++
>
> It looks like the new tests are quite unstable when using a debug kernel:
>
> https://netdev.bots.linux.dev/contest.html?remote=3Dvirt-net-dbg&test=3Dt=
ls
>
> It looks like the new peek_window_update test is a borderline timing
> check: 250ms wait hit exactly the 250ms limit.
>
> Can you fix that please?

Also please do not CC security@ for a public patch.

Thanks

>
> pw-bot: cr
>
> Cheers,
> Matt
