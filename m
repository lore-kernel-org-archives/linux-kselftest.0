Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797616957;
	b=lKBwJZPI/Liks7yvaKsNFIr9EDiijj+0JA93y028qB4g9yn+4B/1R9nhBA502kuPdVL5
	 KzAFIaM1PFX+vJp6rGrR9pQ6baxpMOzZGyGVDfB1VZYDRZecIL2YLDxszk4hZdGDZDoys
	 lzaDs7dCNHwdh93tIKIBazgbGxpbIBhMVHw8jD0FWrAVyyVpztQZx215hYBEWRInhqrgy
	 dvZbdsvIGf/h8y6amXSwOyKI/BTpsaHqgsQVALWlR1S0JI1pAuRhMga28v3xu+6qEj3aX
	 554AqvaMFGHl5QQFm5LqNGWtglcmP2ko74y436sL1+CC3D0U9/aHYoyHYmC2Rb4DRYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=AeBJ6gjM7RXrzG8cr2usjVTAwE6aZ+2Dn7JZQkMIHXk=;
	b=Qw7lLGcxWZLYSwhmZb6JJ/bQNmqd4IwSHOs9vbHQxMPmbDnZEuHYrD7zCZIOM9JzpAmM
	 G6LeZc7ax86oiNkfJVYdEZMYI4FoqWQSL83dsnF/4RWLiQjoQkh/bPrRUKUar/gZhftUc
	 HRV05Rt4ksbLdc9RQUfQYRJJ27x/PMPt1+A+8J0uImdgT884/zViw3n5Z9We+4vUgo1jj
	 nSeB8vqIxGLRq1Jz4Eo1FwBn4SFRiCDLOReX61O4ONUM814Ey5VwOiRczWAQyksC7z6jD
	 LzC5DH1KN+MXGuzrttSoN8YHpmj1SKZNK8rXbqEC/icyWvelj9IzkbeEMBW/9KuaU/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=nU6XL+Zc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428C9606A685
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 18:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 428C9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=nU6XL+Zc
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-9495c633eb5so130275885a.1
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 10:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797616956; cv=none;
        d=google.com; s=arc-20260327;
        b=NGvrvh1I8rFl5EvZZlGreU4OLD/2/CEIM0j3mrOnpYn6mzAZ7mmC0BT6Kpd23tdaPU
         kHQTN6irMDWtxt3AOHbwrxGCbttjxdjhu5hm6e9P8XGt6lgbEobCLO4qT3NsJ7kDsNB6
         R55XLiWpM13t2Tz1AO3lUK1V7LUC56r2GfYtfarU5CREu7uZlfiMP8gOuBYiy7qF0BnK
         oM5DARBrE9GQae1H9+2gMMiMbH/TQ8p6gvYDnVKAzlVQT8usxjZkPHyD8IgMEbgSrAVn
         efWTg2Mzx5EOuRktQLChRely43c6YZOuGjXRig7mtuMn+HngK+YOZtq7zBExcVtXPRKa
         o7fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AeBJ6gjM7RXrzG8cr2usjVTAwE6aZ+2Dn7JZQkMIHXk=;
        fh=XMHu45L9QkgiXFMREUmPXTgTFMpXbDsk3M//YXu0tV4=;
        b=rw0jtm4aQJ7fL/1SN2bAnupjks9xxoo9tVQlqbkoB1HKp2ro7F4FiXlMnhftNnk+19
         r67oXxIJDLPmG4UEm2u6fZ8lx1ujqgGTKQl/MeYDh7VmH/u6UxYWfRowpNom3kWmSmkm
         gDSTtT4SaZFGxef1vXI7dQ4wfZHXaLRG074Exqs/sFIlagw0nOSxXQEI914aGD4reahI
         gdcPE9wOt1VIDmQfKgfNciKyGMHZjwgVJ5w75KVoNVZTSIlYlt+AVg1zdJMTIf3t39NL
         tvje7D/QOJV18Tt1vqc3/d7H1meg+rwjtkxpSanD1WCjBJhU0i5vnEsZoN3fMSvKQxuu
         lVVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1797616956; x=1798221756; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AeBJ6gjM7RXrzG8cr2usjVTAwE6aZ+2Dn7JZQkMIHXk=;
        b=nU6XL+ZccB/YmKcCikMu1cFGLADzMmPI4yqDMumcCtTK8Ox7JEKuXBaGKkoQkSrQiJ
         LkVRJlLudReHPgCi6vNEehdrjzhY80fpnPlweeL7jbAFsilCjDPxaMlsOzAQBibPXmUf
         VLzX1giAHdqM3YsM2EAT4lg6pRvaH8lvah/lo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616956; x=1798221756;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AeBJ6gjM7RXrzG8cr2usjVTAwE6aZ+2Dn7JZQkMIHXk=;
        b=RHoNtHLNZPn6kBUtfKspDZqV5jGZ573G4QQAApgnlskwsJbetcfIdV0vAy1PlPK/3Y
         u+uPqlJR+f1l148ruMIr9D8UdhHtm6gIYiWfZVjCfnzdziO4GS/mC1fVzZlA5zZDcLLE
         mSuLy5OdVYhJIWK+PkDIn3NUadFH+apoU4IILON32P6RHkC6s/rs631A/YNpg2BrmsVu
         aY1QEh3yt2GOi5VTveuJ6HVsexPO//mya6JIhGTey/q/kR4JJCO8d9QiuyWlnjVqjNKZ
         1SRw445k+AaBqajJ2lZm1srwwDC3iGc5YHHvLUJx1P6LHyXUawZqKPBxxlDS6RgdHMlJ
         JokA==
X-Forwarded-Encrypted: i=1; AL+hErHtni5jPEt2D28FnJRQcQR4RLq+WwSqBFJ+7zKxxzi3pvBq+DwDwFmJqtn6Fh7vcQVSoOBn1H78yWay1DzWz58=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPG3XMvepFzrjh1SJdNm4xdrDVuN+wWrFeNDJrPoEyJ6vKfAGf
	NXT1GZQAChA2x+zP9OSrh9qY3rRwVj4dPRdNA6htRKbVmqrrZH+/ldBzEtSZ6IMn0IwJBSxMXFO
	yh7z2PqsRUJMwTSeHkjBSSNTUFfREHcqjQz3k0KlQLw==
X-Gm-Gg: AZFdTZe1sFiHQWegNQjl3WKwvdziw4pDBxldW/1SSBKQCzZAJ2Ve8WbNxQ0jtJ3nZKb
	VqDczsJ+KmdwuEZoaEjSy3LQqRxIJGWQ6u80XESZYXvcBjZIksguRAaEjXNMmpEcxXSVGY/iqK2
	Y+fTHU+bCF0aXze+RiH6EdKZO9XzL6brepfKbSCHQc97Nq+PBT00AWgiQbJAFSVUG52awcli5ql
	RPCj0ue3QDlPA5+9p4EU03drPGjLggyupog5XXGw76ZTgKB7YFuZd9Gc36JBpQ4I90oSFPfpIzn
	7HLh3OV1TULSAl57n9gsrgddTw4FWHIYN33kTZBjqfqjx3VbIaVO1nMJ9TxyJTNEfJgbB6TBVPx
	Iy+9GHb6cRSz3yOu9dx6++5cmggvjjPqYGqaBP2uMbT0jFA4WVQeyjG7Wa28NKXEyO2kJMBG317
	ElfZ2z60A9JLHm
X-Received: by 2002:a05:620a:ac19:b0:94c:a02e:77dc with SMTP id
 af79cd13be357-94f11812ff0mr914538785a.41.1797616956114; Fri, 18 Dec 2026
 10:02:36 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218170435.901059-1-jamz@amazon.com>
In-Reply-To: <20261218170435.901059-1-jamz@amazon.com>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Fri, 18 Dec 2026 19:02:25 +0100
X-Gm-Features: Aa3M54oDpEfzYuYIwQOxngXJF63yVqONu5qoMmKDQhzoXMt8KbUK20bXk7_1h9g
Message-ID: <CAJfpegud64bbgEoSBz+JyCSKC00udXL-gLJiQgQUBJCzQ+53-A@mail.gmail.com>
Subject: Re: [PATCH 0/2] selftests/fuse: fix the FUSE_OPEN_ATOMIC selftests
To: Jimmy Zuber <jamz@amazon.com>
Cc: fuse-devel@lists.linux.dev, linux-kselftest@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, Bernd Schubert <bernd@bsbernd.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 18:04, Jimmy Zuber <jamz@amazon.com> wrote:
>
> Two small fixes for the fuse selftests in for-next after the
> FUSE_OPEN_ATOMIC series:
>
> 1. atomic_open_test.c was missing from the applied selftest commit, so
>    the fuse selftests do not build. Add it as posted in v9.

I did run that test, but of course it existed in my tree untracked,
not sure how that happened...

> 2. write_extend_eof_test and writeback_short_write_test answer unknown
>    requests with -EOPNOTSUPP. The kernel falls back from
>    FUSE_OPEN_ATOMIC on -ENOSYS only, so all their tests fail. Answer
>    with -ENOSYS.

Thanks, added.

Miklos
