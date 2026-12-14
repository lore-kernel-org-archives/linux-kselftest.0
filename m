Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273316;
	b=ooWTn0RHllIoaO9gTs4KSH1WlmhtGnB+LV1MDuq6t7uYmNRWAS0Z4qMjBOoLTJh4jimF
	 93o12CJsi58O1+97n+po4Cz+Q2TJyYcF5O7/AsYYjXPv9148Iwg7SLrOOF0K1qFAj7I3k
	 ijE4UizOzHJDIQgMNo1YG9LKHH7/Zt2pZFMa3OJL17T4CMsnVUebgYUQTxtfmQqFzsIF/
	 bEDxpHXoaJXtiPjrtGJWk7VtEsOxzG2T3GaPf7CX6+7QDHoau3m1aad5vqkbs3VrOZDxD
	 hvs/ckeGP+a6ejd6u+HPR9chLn2X053fgPdQfp1LLmk6azHqyG7xsRCJzrY/8KPxLPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
	b=Y5323CJ1MGRn02mDzF5X0TZqkCwo4z990aLI34JnUPSaRSvHiA6ffoBvJzjxEJqe4BEx
	 AoN7lof6LUFMdOvcQljKMuSk+Jyy1tE6oRgJx+VvjEXhLw4SCAo8JqV1jT8B+yR4TdtKX
	 C4dHDH1pvZv4cseLvpfba8tQYqE8Eng2Mm+P51Xhnsz2u0J+xczdSnZcnVWaj1GoqAbXd
	 syiwB89b+rdP6oh7jqJVliPGsEKHVgkTIlqUuQ6s4DVzMrj+CwWj202j6AnlwXxeYd1Fu
	 023SaC3Ht8RomJhf9gZlBLAL81tcPWp8JAixmHSDFJq3Xsx2S+Dj8OFeVzYE2zdq0Jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i+0030ti;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C94606A33E
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 18:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1C94606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i+0030ti
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55df91cf1e0so63501cf.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:35:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273315; cv=none;
        d=google.com; s=arc-20260327;
        b=pNXbwrnrO4JZ6BGhsyg4BsaUAA8eIYeSIQlh1sDW5yKmhl/CpdmM1WLFUx3qviMl+I
         KxtaSktEYzDGjcfZjPTAAmV/0fzZ+AQAVIBxHyZVbCIyc+XQhBOWTGaNqv6VbRMGLOKF
         ub0SfShZ0vQwr/+TeDapvPyFfBCvb2ZOld3YFIg3c8KNoXibNhvA5CVM3mISk+Guh2hi
         CqLSdrDDIaO3QDw4dke2OPzuP0cr6i83njPtJb8f2j8J/PgWbefi0rAxiw6FHtkEkNbJ
         mdlz65pDuhotkgXJ8Jac8DUINt65eFKJGi515xqkckWai8TDo3CU/LGwT/pMxyDh6Ecl
         GnzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        fh=KyEMEbuK2MSXk3k/QfXYoMWPKEhd0YsOnPTFqkDhkS8=;
        b=ruZB6Br37mV/L/LjENsl6ZYIEBIGYopxg2v3xI9cqxKoABCZrUUXYiHPFMFavg2cMK
         tzihmbGTwXD8RGReVgBpDqWo5Bdj2yZ+0j6pfqBHju066szxr8LRUzYIE4t7F71OcT/B
         mOIR1CSmCeicTH0GwpOafyV9JCatGOgxxKQCL0l/508LGW9QGQEZv/bloacY8Z/UikgL
         NU+e2B8t4P1SW8iHqRGIraK/YzKHgFnE8TwFGB+MY2CvP5xmlMumR7iLEleWluIR3fZ6
         POd0ZUtsWwTZx+xQ9Yt8oLacOyKBiIfCWRaNkwhP1UEZsnc/Se45leKNdagylVxhhQ+B
         rGSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273315; x=1797878115; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        b=i+0030tiiicVcOa2tfwfKqL5crzcWjwAByG4/HjpYeJbijFNy82t40MnNWajGHv5tA
         nvtXJdYg6Gc3ta/q2Ru42OVYmlN9q1MWF7zn3ddK31korR1RTv1GDkxohuNaiFpKJqCd
         6eun9PaZeDz77qAWUgHdfuGpXEoCuCObwiDKRo+oP7RYTpsRKOMp1BbcNAbxyDOG7T06
         55xRJOIDzAKHIyFy1EsG7as2D3dAciq2DL0JJPZvfr77F0yYpWLA3erSigk4fI+lmc6S
         C3Ap3OeFNYFtWi+DS3SQ9i2bpLLfUOTASHGdy4i1fgVzpeSsmVgSK0oL4EEGfUcPP8WI
         GU+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273315; x=1797878115;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZJu7uK2oshbOriTMc+nEUNgKFRf5ftyzfGDEAX6hfc=;
        b=RISj1LGC2pNY3z8j4gWZimDvd6X65DbYAR5vgV0CB/rZG4SOReLHubbhRWzOYZbljh
         LGgAWfyi4BI5Oml6Uvkwyo3pdgzHD3UXMY0cOIymfNKX+f2PZM+mcmUOAnzEoPXFhgZh
         pOb2hhS1+sArwHHxcNrJc+7kEYvGt2kNI0Yy0PMfTox/bjujQJ2+Ko2V62t50s7Hs2LE
         +nzrFtEBqC71G+y3s5MbM+cEsV6a4lkXT+QwpNI8LN6qAyUz7efVJ57lOqmatgmp2NHZ
         r+R3WVDc5jiB06HZgLtEUKhW/42AN+e1RA82pfpnuWAWOU5wpqdVghs9KATvFY2ejRzT
         bJ2g==
X-Forwarded-Encrypted: i=1; AL+hErGRsWwgBPby92MLzypAnh46LWNunl2Fuq0qv62A82r5GHAl+r9kEYNCMu6myjI9Sb7AKL/EFR02SSWKoTBIFpI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bKNOi1rctoiLrBnRrKWsZPEXRZssdCwDOGKYCQIiaSal7DLVu
	6gMwDnFH7McBEQ93lVUA+wFSza0dtLRinTvVZFdzr+7DilA7MH8jAnQv5XgHphnLXp9v3RXAXiF
	vbeHGYLml20b7vb0sSBQvv6OlIiDS0omElrptvdry
X-Gm-Gg: AZFdTZfP4Crr1fY1v7yWTVItbsdu03famhsajexuTjEebsny2Sp2g7cfWSwaTcVCzvm
	38ObAnglGz8LnBHeQYmu1ZHUlXhmWkfBUZYn047+RfORQ39arYgarO8U/enILO9WIfKeiIdKCHg
	0L15IwSJKxgAKjVFsBEX9fu1FMTPSRd+s7KsdGUwgJ/9ljpClcl+/xD5UYFtm1bo5My17urKpa0
	SQo6CNj8XYp3IeUbo7fq0yp7WDJPCa2H/nnc17dxGQ3VdMmEQMO+5SVKt5kr0PkTyoKXKDOviD6
	5tMuw73gDoiKkSCh8RLPDta2UBQYo81ZKTIiX0w8MfjZ+wQH/kvdrVJzYvsCgJUWziCxqiJKmhj
	+DMjvXk3yOB9pp6B3Rt8IBNOh4MBYDDKTLNYdIG8xJoJq6GRfAcp1VgN7r/bYyMZFpXZBwTIANs
	pUJsW+Qg5SThycXY7tBDzgWKqAVcCxpskyM6ikvEL7bRGOqSE=
X-Received: by 2002:ac8:5c94:0:b0:55e:36fd:9305 with SMTP id
 d75a77b69052e-5602f3d369emr252671cf.26.1797273314162; Mon, 14 Dec 2026
 10:35:14 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com> <20261214030448.2826328-6-souravpanda@google.com>
In-Reply-To: <20261214030448.2826328-6-souravpanda@google.com>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 14 Dec 2026 10:35:02 -0800
X-Gm-Features: Aa3M54qyHQvuSjQBMeDvZzZDLuzjd6ZJ38l7hSxTrekGQe9c91rvkW2wCGRWEh8
Message-ID: <CANruzcS6y71eY6T9KMXNCe0yEdMzprt+bEb5PxEjoPrD6q43Rg@mail.gmail.com>
Subject: Re: [PATCH 5/7] vfs: allow fallocate() on character devices
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, 
	linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 7:04=E2=80=AFPM Sourav Panda <souravpanda@google.co=
m> wrote:
>
> vfs_fallocate() returns -ENODEV for anything that is not a regular file
> or a block device, before it looks at f_op->fallocate.  Let character
> devices through as well, so that a driver can implement ->fallocate().
>
> No character device in the tree implements ->fallocate() today.  For
> those the only change is the error.  Instead of -ENODEV they now get
> what the checks further down return, which for an otherwise valid
> request is -EOPNOTSUPP from the f_op->fallocate test, as for a regular
> file on a filesystem without ->fallocate().
>
> The first user is device-dax, in a later patch, where punching a hole
> releases device memory.  An ioctl could do that too, but
> madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
> FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
> through ->fallocate() lets an allocator release part of a device-dax
> mapping with the madvise() call it already uses for shmem.
>
> The permission and sanity checks in vfs_fallocate() are unchanged and
> still run before the driver is called.
>
> Signed-off-by: Sourav Panda <souravpanda@google.com>
> ---
>  fs/open.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/fs/open.c b/fs/open.c
> index bb484b07390ac..95ae2d2c1f075 100644
> --- a/fs/open.c
> +++ b/fs/open.c
> @@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff_t=
 offset, loff_t len)
>         if (S_ISDIR(inode->i_mode))
>                 return -EISDIR;
>
> -       if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> +       if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> +           !S_ISCHR(inode->i_mode))
>                 return -ENODEV;
>
>         /* Check for wraparound */
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

Got feedback from Christian Brauner <brauner@kernel.org> to revert to
the RFC implementation wherein we do

+ if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
+    !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))

https://lore.kernel.org/linux-mm/20261214-punkrock-befruchten-wahlgang-bd0d=
71b822a2@brauner/
