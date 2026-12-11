Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002450;
	b=PrpgXc+dldkKAN1afG4FxbFeFbguDrqKI2U10LKga8L9ACip/jlvk+lMYIhFu9Z03U3W
	 7jcfbs6E3fA+KsEThCzdd8BIxAfkHxjlpev/hKEHlhlXAcWkTzhHMMmkYalhkyqOmnr1W
	 JaTPpPPGGLCBo16n0+fyVSyjPSWu1iCTfqCekbwZKdSX++3VPvcox+vMT2plPmagQwCfU
	 DEDxu4U+yXGWDGy5cppcuzGTrQvGIb6bpp2ocOeMEbEtxjeO8oUoIU4/UE1kIecYXpbHL
	 6qf4MP/iN/quhySIjeNAlY4trkqZugJmZIOFF2RS/fEq323gyGptXb+0DsBj4xTZCbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v4+UaF+lgM67e8UyZQC5q8sdLpEXYO04pnR2+Zm/5FU=;
	b=ORISEnqPAcsX06qVS9lP2BbXb+TzXfvihqwrxHDquTAshP9E/0rCbNSdN86H1f7Ez4Wn
	 tCN8ZTn1RZGwTP1Z+0fCsQWXvKmZ1DqPlMe7myNXloW+QG1M/gjpBCaCvzOvQ5euuspYZ
	 GCsD62CGOFUWrt8IeYhQD1syvozJNjPYT/BEjXh/To4Ad7RnoIl0hDBdXqIILdrSalApv
	 NAzfEWgDbqyzQb2a0RvEi5W+zMqh0FS5pPB3NJzIMh2o7gt48XpANcpUMXta/1RPtZ0AI
	 JC5ZHIRPAK2YIgppq6NcVi9F1eE65uamOxOnXOKwW6iluV5JRo0PQktn9y7BZFZn+Vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SY1B4S4T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA51C606A325
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 15:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA51C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SY1B4S4T
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-99e0b1ee864so309891241.1
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 07:20:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002448; cv=none;
        d=google.com; s=arc-20260327;
        b=VR/gas9qR52NJtDrEsaX2+iA0Vs1ueXPt1ARgL+J5GhE51ZdgRy7F8e+fSKnP+QLOH
         BNOy0aUpbxCzXTVb6CMYz9z5+WzRxgfUHMd4vwixai6+aEQTSTcsh5ldIx3rPfofO/Bh
         rnzZ9NpNa4DaiVJ9+HRfFV9EqbboSAdlJw+XbtuIm2fnFSzurK8SVaVQCee2uBCdmpSv
         mEsSEOY96XrBGeAxhdWw5WFKwlNPKJVU5SN80OqSi5o0K4OAuuazqf5ldlIVefrDl9Vh
         I7eqL6e5tY0Lo2IvobA4w8nxMyQi31NAS+MnCEm+8YmR6eUTxi+eYkZD0DrSV2OPuSyY
         YMcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v4+UaF+lgM67e8UyZQC5q8sdLpEXYO04pnR2+Zm/5FU=;
        fh=6uzz+f1/m3RhUUe6ZvcD0jhDcXrUxmyKqecosfWMSwM=;
        b=L4CA26IiJkLWNy+Osn43P2Q48Tn+ko43sWrq9MngDgepNwax3LpzTXYGKOy4q0lUXU
         VzvL4OWt8O6GJQ/FJyCNtILrAo7+MWh7ZEEmSBhRxQ2wBBeF976DTftUuxcYJoZCAn1c
         pwUP0onodd15Qc3mgcClAGY+eDFe2SGMVb0+fMOa0PQhQCnW3XvaAfDgyEZaGaoWik6w
         r6RBx7MivnexVElOwwcF9PeBjxyanwGIj9MBP554qUmUDq5BLrBlTmb9cMIU1SNLQSEO
         5IIESv7vA+QND/ewVSO2GqFFL+p72wJ+SaZma7lyhNz6FtnRwFL5tZ5qcR4YOgZOVYe4
         Y/+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797002448; x=1797607248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v4+UaF+lgM67e8UyZQC5q8sdLpEXYO04pnR2+Zm/5FU=;
        b=SY1B4S4TwCwFf2qwJdKb41mp8/jeCghBFkzYY45KFxevEJdzrltiecoupdtPR5pE+y
         oyuReT0iOpG2Ygg4LOxpXOT1i9ccJS7EFx18Ojp928GHrXsQCfyvSOUOKE1lY8Nw7ukZ
         BZrxtyzVXPTCYc+tl2HbpzpJlmnHwyNFRDduTkUaCjiTvYWd4jL8PHTwJJDIpAVPVvr1
         9RsmQxqlCWMRmnOwxAyVt7BJUQoOGsFgW1x6V/oKfr39Dp+o3UI1f/NWGDT4d2oAc1Q9
         Qcomdu6NphiDDQ4u640OqdWbMkSmxVBA9h3Cquwumogs2/hUU8f07wY3AIvxOQxWDpFO
         D17Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002448; x=1797607248;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v4+UaF+lgM67e8UyZQC5q8sdLpEXYO04pnR2+Zm/5FU=;
        b=GJJ+W2gRt1yB1mPZHhpKRzHiSJ0xZWxRPzftIrrd7C0vGu+3T/yBdrXz4It8pbFu5W
         XP1gxeCSLmBsguJs6YAXn4OG1hsBK2xbb208X3b9jJjXOc/FQ5vctMOHjBU5OW28rsVf
         wkqkgCAtEjtqdiqAcUuSGtai26czSUsYVElI4Dnl+WSPXbdD0xqiKEPSQzCCsknr4jaN
         oxOmPA2Sj3PIgpSyGOcCm87XyHyN/6xjPRu5JESFl7slgMADp6rgNWQCB62DWehTxC8L
         fxrBDOsLXXY1vkU+j2m6Vmc61/eq2zE5SISMljh67ZUopvmAo/9IARduJbTC03M7Y3T+
         pQ4A==
X-Forwarded-Encrypted: i=1; AL+hErFYB4yOu31/FsddlCUUtjT+IrLsiSx5KLCZrHZ2RqiF/jeTWhz8XDpR6q2Ug42/vowMjdA0EB/8/m8rS/kiop0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVGrYxuELZPf6deevps70MrJ1msvorzoCTaI4aPNqCCKu8H8oi
	fnfBwcrdUdxSrwaIuLy9+kiG+LXq6fo6BUDB0T+nf5zvTZHHaxC4nAEnzdNziwBMD1Ws7Gtpt5g
	J83z/BKvJQiW754nxnaVylrKuu6GVpuNEjCUfTe95ywwyaT/SEmupobQ1
X-Gm-Gg: AZFdTZfVkmrLNrYNEHksfQFLcRigr+oUvJ0/6C96xT6eYzkAdf09+yknysYoCvwky2i
	F5BO5BAKAS5LSt3uZzrrx5GvmhTobri9kXaKzCHs4dHYn4/8W6SeI1LFBou5jy4iiszhk+WpIeC
	TZcY6ABnxZF+jor4+Lk6iLJ85GrIs/ef2iIXV+kSSbTrzg/NuXEflzRdkKC5XWcsT1FiMuBJ8Fj
	3IhLHwCLtkrfG8oYQQT1JArDgDh1ktuzwvrBfGa7bq4IWe3EpCmNtdwaNNrcdHju7D2HU6H59du
	st55nUk0hHUBT7qKfcr0ILlDz5ekhMDuA/wMhPzsFPIk2nn+x1pAg+Xim6GpRMJLhCDjeBOE5zz
	MnXqVAkbiBape568xgtFhgIBBTLbXcvVX1HYjN7xU1L53DLFfCoGjHcceg418BGzgE6Xz
X-Received: by 2002:a05:6102:c07:b0:7c3:2f13:d905 with SMTP id
 ada2fe7eead31-7db72d5f65bmr2670473137.3.1797002447654; Fri, 11 Dec 2026
 07:20:47 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209145227.114323-1-alex@amutable.com> <20261211-exzess-trauben-kritik-10249fb2913e@brauner>
 <axwS7OPpClBx8yA4@hallyn.com>
In-Reply-To: <axwS7OPpClBx8yA4@hallyn.com>
From: Alexander Mikhalitsyn <alex@amutable.com>
Date: Fri, 11 Dec 2026 16:20:36 +0100
X-Gm-Features: Aa3M54qlNhaQ2cs5UaA9Ff1Vu6RDZIbUQu84tF8xcD7NIUpWdtodeN8SmoRd81g
Message-ID: <CAL65ydQ7Z3iQUS9MmcgodG-knQ5JR5pjcffi7EdcBUb4n33ngw@mail.gmail.com>
Subject: Re: [PATCH 0/3] A few user namespace/idmapping fixes
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: Christian Brauner <brauner@kernel.org>, josef@toxicpanda.com, stgraber@stgraber.org, 
	linux-fsdevel@vger.kernel.org, Seth Forshee <sforshee@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Manfred Spraul <manfred@colorfullife.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Shuah Khan <shuah@kernel.org>, 
	"Eric W. Biederman" <ebiederm@xmission.com>, 
	Natasha Klaus <natalie.klaus@runtimeverification.com>, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:12=E2=80=AFPM Serge E. Hallyn <serge@hallyn.com> =
wrote:
>
> On Fri, Dec 11, 2026 at 04:07:40PM +0100, Christian Brauner wrote:
> > On Wed, 09 Dec 2026 15:52:00 +0100, Alexander Mikhalitsyn wrote:
> > > In this small patchset I suggest 2 sanity fixes to make sure that we
> > > prevent objects belonging to the user namespace from being owned by
> > > foreign IDs (i.e UID/GID which are not mapped to the user namespace).
> > >
> > > Examples of this principle include:
> > > - user namespaces themselves (when user namespace is created we do
> > >                               k{u,g}id_has_mapping() against ns->pare=
nt),
> > > - all filesystems (in generic VFS code we have sanity checks failing
> > >                with EOVERFLOW if uid/gid is not representable in
> > >                sb->s_user_ns).
> > >
> > > [...]
> >
> > Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
> > Patches in the vfs-7.5.misc branch should appear in linux-next soon.
> >
> > Please report any outstanding bugs that were missed during review in a
> > new review to the original patch series allowing us to drop it.
> >
> > It's encouraged to provide Acked-bys and Reviewed-bys even though the
> > patch has now been applied. If possible patch trailers will be updated.
>
> Thanks, yeah, I meant to reply yesterday.  I think it's all good, and
>
> Acked-by: Serge Hallyn <serge@hallyn.com>
>
> though I could imagine there being a user out there who's creating
> ipc entries as overflowuid and happy with it, and now may have to
> work around this failure.  But it's probably for the best.

Thanks for a review, Serge ;-)
