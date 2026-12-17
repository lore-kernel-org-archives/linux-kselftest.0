Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797500070;
	b=mQI+XeWWLUdgoVt6ABguz4qqHb/JWay7Eqa9Ia85j93G+XWGi9K9WXOzFKuJKR8G4utP
	 xM35KBaP+/14NFVpwyZip+VshWRNx1W4r8nbBLr9454WIr+z2PCzdEoqvpydSfe2OQtao
	 EOAX7VdlKFn1cY2wV7BwY8nyUDb/hSgeb+rg28rhxQQw4mNoq86n6Ll43DDm4uXLXCA1k
	 lZBLXh1RYETszSROPDCyq90dK8DttDpW0snOJobT/4DjM1EfLHR+Kqtl1rpDbqk+HckXr
	 NOxp36Eyk3kJZyHM9xR9yFi6dT2rYPbHCH0oZLWC/fhW7jbFgQYfroDW+m1y5JIrEmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CbhkekR/Mf3LWXtW07DhV09Nhm+hteWfsurR9yUbecc=;
	b=44QI4MTH5tlfs/SvnDl6b48lIRk22MpJwNZA4oSJ1SdD6MOCcSaYKNNJDrzyfifitu/8
	 Z4F1apek1/TmOZKQiS0D0Jhcj4PU+k40u7I9q0mjVFHoRJpylk0wtKybXJQObxr2dAFp3
	 SGsPHAOQeGTeoYMXLJmWVrmWvXBdUGWPywW6lObyTDkMRvdth21qgMncQWoK0/u24gXqc
	 xpbHm1ip9jQwqa+o6kZ9zp6CMTBtPW3nA9cTbFky8mwzhGl2nEY7t/8lstS/ZlLaOG6aK
	 6Vqoapafb+Z3GZj3DbbFa5NpxR/3TKgHu36tYBRsxHItwX9oGHl9P9J24lq6hJZ/fMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzph7riD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E6E606A689
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 09:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08E6E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzph7riD
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so562343a12.2
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 01:34:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797500068; cv=none;
        d=google.com; s=arc-20260327;
        b=QNMXg+bcNagafTpKDx9TaJIm8Iir86/eHJe5+VKFHoJzDGHeSL79bQlP12jIE6OzCl
         KS+2A4auODHtaqe80bUY0YOW+H4yau/FLLAA9GObWCsj85z2fkSiYvM9Bt6R8FkBxAAu
         DpntZGiPC8YLQs/zsV3ZeAzDgg/OkPQe3cyE7SDXHZfghjG1YbKDibRyzkgutKloopoA
         gVKmHP+QXwIZ9hr+UXfEtsIg3uhEWjCmuwBbCU8C+m4fpafemgLZV6/gHEsDR/A/xv7Q
         /tejnDm6rBsj9DyO3QKD1mDRWAMHAwC7cful/CwxvAEzSPBwpo2YZ0LoJPeThxS0tfC7
         hZUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CbhkekR/Mf3LWXtW07DhV09Nhm+hteWfsurR9yUbecc=;
        fh=Em3UE+wx8nG409sFk7nGpgUm6Iixt/ChhBRoKsVk8wo=;
        b=JmWmhYaHzVHgzzac2BHWNNS7dJp+isbKW5VX7wv8ZqpWB12EP4i3O6kypycQuGNrlu
         n4mNrZRJueNkf0nUm30di5PyohpddciG8JKiu6n/ymuFPRc+Cb5nrFHGaSRq7x+DthVC
         x4nDCvIRTtSBZY0gdcgu9wfc6tB/ty8YylRR/5WIcIu3hztfYtXvK3CIqNDk432v3N0k
         Kx6hS8tvVVRM2UqaBDNPGS0jCkbPMG0+drXT+MFQQkhUBC8MXkzBswhnOpAiwcAjZRXO
         wbbYt7zqW1bbMD9SjQj5Wyj0hZcaJw+NTS3ObSvchZp3ZkOoKOo3fvSRJliMz2iWV0DD
         m0RA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500068; x=1798104868; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CbhkekR/Mf3LWXtW07DhV09Nhm+hteWfsurR9yUbecc=;
        b=kzph7riDrQhvdajJawSmWCI8e2+H96SvFu7c4a+xCpiD8hDZJKPjZPnofKprC8nWk9
         DdRRkv3/A8bt/Vf/FrR+A+oF7Ht8sCiSflk2u4UoeHXesmNlEFi9fJod77LyPCD9qT7D
         AdO9yWu/97OelwKIA6TpwuqfqrH8ydwZBNZIAZrxYxeddpd2BUWtNdgjryh8RYYecHBL
         Nl9xsLGoPqp5GDAH5cdZ0Fj2ykaZR1VQFRx8pASzKknZEqKXRk6QyeSRhfW5saDexEPn
         Z2tjwrIi9ttnFJ74+MRzeG578ySOBGDvn+l10gaVnM4elYriwho1NbJBAsUISkCYaWeh
         yioQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500068; x=1798104868;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CbhkekR/Mf3LWXtW07DhV09Nhm+hteWfsurR9yUbecc=;
        b=tRXy0NjSo5LuMyI1rTznzGti/fwKWsJWzr+voD6HeHk1FZInv2ZEj84PgNJU0z2cxQ
         lh4cMae2kUPkd8VsbjQa4lZcvJB65VQBtRPeMudOdI27hs9+RWVoUmErHAhEq0T1nKMC
         pdeJZGZmYpPQEjw2AmUm5HzZyCRUbZeKffQ7dacvTz34r3GfPOtHLtxU25wF9qU0QeRz
         QGCwRBI13fHNmhRpNqItDnm0AbMyw0cM7h/9/2czjOM3oVJQ6GHnwuQ95HIEhjGt5Qts
         o6B8RDxlOy6mULu5GQVHHJMKH1maAZbii6XZnq/tJrvhwYsBCcNterienVhk/gRKxSL0
         zCYw==
X-Forwarded-Encrypted: i=1; AL+hErG3GnM5NAodOCFopU4NflAhI2DwjZVjfUNZ1HXnTd1cskZW5umXZ+jzkdvtSS+E+rapXwPKmmMrNW6dQFHJ8WE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQtKljdEoYPtTgE/niFe1ElrQTjqRovuR4BCPp54qT6Xog2zPS
	i1YP/Tx5aQ03wVsh01I0TC4Dz3YCxoE7t79Og4WKaySxKmmxsp0WCcHkTpBFLSmD1RIZGRLTCsl
	x7w8aTcgXZpqk4WAIhcN5JxrEtZnIJ9PAkLEC/AFe2g==
X-Gm-Gg: AZFdTZeJ8jRcE0/VIESx2Gy+zmkPUbKJxOJhNgcD5Q7Z8h9fBokxjVrt8IcL5gtzxOF
	uc8xGnI6CuTEy9D3R/Y8oAnwyMamrmD+vfEI8JZHHHrVl+vq2Zulcwu0xtdLQKcHmt7ahzc2+4F
	f1eM7RLW4hGaQL4L/9gkrmdTDyUAIE80VSrvYSO49+cBkBahkvaIGBOZOMUFRN+hvhaPPAuwD2i
	diTezLaLBs6I9tPMxfZ+5036yKqQp3L+0caRQRmCsYhTObgln5XWBkAUzl6FKrb2sDkMjOAriGr
	P8R9nmOlKV4Si/zQ4YS0oEO6i3jUNZjFfbYFimaSYAqObGgmKlzyH05hNcW6NTqSa9LbEYzylmx
	dkd/5W9GHgr9QRO4gI/avmueFKr4H0SD2qq6+PLlHWq1GWAfFdsE7VMi9FqprTSkk3OJFvNNG7a
	Sz5LVb7jz/ThveffjoXO5qb044mN9IHAjrLO2X
X-Received: by 2002:a05:6402:2551:b0:6bc:6dae:9b6f with SMTP id
 4fb4d7f45d1cf-6cb3633f40emr723229a12.42.1797500068031; Thu, 17 Dec 2026
 01:34:28 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214121529.1640-1-rinkairinne2.28@gmail.com>
In-Reply-To: <20261214121529.1640-1-rinkairinne2.28@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 17 Dec 2026 10:34:16 +0100
X-Gm-Features: Aa3M54o_FRUHGE_Ek8C2G3BAXubhFJ_9pZMyDW809hkw0ROiOfWBfwob-Ai_0pU
Message-ID: <CAOQ4uxjo8PWXongNAE+PZA7rD0+OHNVQeeXskA0AZTq8UZ6qKQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] ovl: keep one overlay inode per upper inode after
 copy up
To: JUCK-Kurohasu <rinkairinne2.28@gmail.com>
Cc: linux-unionfs@vger.kernel.org, miklos@szeredi.hu, shuah@kernel.org, 
	vgoyal@redhat.com, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 1:15=E2=80=AFPM JUCK-Kurohasu <rinkairinne2.28@gmai=
l.com> wrote:
>
> From: "JUCK (Kohei Shimo)" <rinkairinne2.28@gmail.com>
>
> Hi,
>
> After copy up, overlayfs can end up with two overlay inodes for one upper
> inode, when a lookup of the upper cannot decode the origin of the copy
> up: in a mount made from a user namespace, with a lower fs without export
> operations, or with a lower fs with a null or duplicate uuid.  The names
> then differ in st_ino and do not share flock() locks, POSIX locks,
> inotify watches or the ETXTBSY check.

Hi JUCK,

Thanks for the patches.
Sorry I didn't have time to review them yet.
I did actually but didn't have time to author a proper reply.

Basically I could take the first patch but I don't like the 2nd.

You did not mention if you came across this in production and whether
this is urgent to some users that you know about.

This could impact my decision whether to apply only patch 1 or wait for pat=
ch 2.

>
> Patch 1 rehashes the overlay inode on copy up when the key that a lookup
> would use changes.  Patch 2 does the same when the data of a metacopy
> file is copied up.  Patch 3 adds a selftest.
>
> v3:
> - Factor the uuid check of ovl_check_origin_fh() out into
>   ovl_layer_bad_uuid() and use it in ovl_copy_up_lookup_lower() too
>   (Amir).  ovl_copy_up_lookup_lower() now takes a has_origin_fh
>   argument, so that patch 2 can use it as well.
> - Comment why the window between remove_inode_hash() and
>   __insert_inode_hash() is harmless on copy up (Amir).
> - New patch 2 for the metacopy data copy up case, with its own Fixes
>   (Amir).
> - New patch 3 with a selftest (Amir).
>
> v2: https://lore.kernel.org/r/20261209140952.883-1-rinkairinne2.28@gmail.=
com
> Report: https://lore.kernel.org/r/CALKwNC8aXi+piJnC_FKdUcF+j_N24Ujq5V=3DJ=
nsOGmxYFUjtEYA@mail.gmail.com
>
> Question on patch 2: if a metacopy file has a hardlink on the overlay,
> and the dentry of the other name is not cached, a lookup of that name
> that runs between the removal of the metacopy xattr and the rehash can
> still create a second inode.  That lookup no longer follows the redirect
> to the lower, and the inode is not yet hashed by its upper inode.
> Rehashing before the xattr is removed only moves the window the other
> way.  Patch 2 reads the origin xattr before the data copy up, so the
> window is only the few instructions between the removal and the rehash.
> This comes from reading the code; I could not trigger it.  Is that
> acceptable, or would you prefer another approach?

I would prefer to try this approach:

- always set redirect xattr for metacopy copy up in the no origin case
on data copy up:
- remove metacopy xattr
- rehash inode
- remove redirect xattr
as long as redirect xattr exist lookup will follow it to origin
regardless of metacopy
in the case of no origin

Can you try to see if that works and does not add much complication to
ovl_lookup?

Thanks,
Amir.
