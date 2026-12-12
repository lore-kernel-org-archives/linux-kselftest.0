Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109745;
	b=ZLnsD7LUXe7jWInc/P96JDU/qdCQKUhy9KDAwOpRZK4U1eRDNK7sPcNgwzcpyJfWEdMv
	 kfhdNlsY8/vo4pCfTHqZlRv6m3Wv2gFTdvE/PuBnTrLW59dZyaZhBxLIlC8CA3ZBHzKN4
	 5LZUBDwPjrc7wK6ngy2hb6coZt7WWf8TAEQvbNOWqlTiP8WEjJgMrwEDuY9dcO7Bqrmdv
	 tnZ9s5sGDPC29U+rqTF5cSHgh2pQ70w8KN/cXnKhHAYbFkyZcLJQe9xY99amMAOloFpNS
	 0vqQcSrTQkvU8Pwy3zVs5S+QP0+h0wV/JUHz8xplH3aFQNnCqEp+CMs0ln47bN8OT6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Message-ID:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=zgxtwNQyIBEBMEPK55Clvoc3+BVI4AW7+Pq3VvcA8kI=;
	b=ydZTHt9GQvPGi8GUkCnkA+L8zx78E85kN+SZpH/epqxmtYN969rzK6+iw8hN2CjgdxIO
	 bMiF9ZqfKtpdnnsmRvER8EWXnpNNUQWbpcSFMjaRb7NdEPYej5qQNjlLQ49A1OhyE0tBl
	 Y4TMRxhksAs4zv16bTOo+0dR43MR/v+EHSDOEu6tHW8XG3A5Xu7Pu0r4NbZFW6WvcY1mH
	 DZue9YRMH55VEQPILtUgyDSl0IHRosRC0hxd/QBhZ0GZ1R0bc3GXqiiQbKUI7K2THuyS9
	 YcRjUUtc4EY+Yp4hwh1sMLsK7Z3B/amPlNXFaaIDvHRjn5x6FspmywkYcYh2D5JNTWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O3a/QNgA";
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B3E606A31D
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 21:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O3a/QNgA
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-921df7e7f36so28394926d6.3
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 13:09:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797109744; x=1797714544; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:subject:cc:to
         :message-id:date:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zgxtwNQyIBEBMEPK55Clvoc3+BVI4AW7+Pq3VvcA8kI=;
        b=O3a/QNgAgJkKs8gjRnvH8uDESMNAhVcC36dgUktacEHNndUUixB/Ol1P5ULrvylkjk
         67leKUGF6T/gw/MongHYkVh2VOYFvBvAaJf62XXRIFUdvPHzA0+cV8AJjqRIjupRbVoA
         vN+oxGvHB9qqZlI2kkeQJuXsQGo/Pdmz6X/S818bBjlBU5STTYr11d6ExLtyObJlNN7c
         SpbJ9lPXAoF8apOK+FhbPG9z/C/Zt6Pogus3HRZPVSPQF5DhKqn8UyaKxYl8xUl5zcCL
         1V03gQZFTK+kns0/OaJLsKkygVyTU0jUauQQt3gEhH831o1/WnFPJXPJl201tOFjlw9l
         5YpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797109744; x=1797714544;
        h=content-type:mime-version:references:in-reply-to:subject:cc:to
         :message-id:date:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zgxtwNQyIBEBMEPK55Clvoc3+BVI4AW7+Pq3VvcA8kI=;
        b=PsHQ+3TEgbGoNBNcBOD8pjz/jeP4GT3Y9QJShmm2kNEd7p0jnj7KuH/m11sbuYBFvd
         aj+N1w1rkHOD5nevzza6uq9Eqyxdw+Ogjg3wR2vCqZkqUCJQtycY5JvmWY/cmUaugbC2
         9ii70G3ckOYSkcYseRt+FMMDMiAq7H8S0utFr1PGNNUVaCrn3ay8+LcXJHv+FMiv6E0d
         OST2yMVLIib30ePfQmnMAhtLzxaJu91J7GB2Jw0gn4MJQ1DshD3/o4kU7peOppnU+vR9
         GfJPs8oOGb00CeujO5b4b3Se5G/FCw6OB8jg3E1ZGX+yCZdammyILEKlzW6kpEA9758i
         34Dg==
X-Forwarded-Encrypted: i=1; AL+hErHhYA2f7sHvXvipsKGATbfki3+J7eFII3Fn1SxyTIlcXzIc3W+ktVvjIVFqyBb7II22VH75B9I3NfSz4mau+Tg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5W9pL2Ko2pcszjf5Efgm+lLgXRdvYWPuuEjziieEom9uGZ8mr
	KXl21chveN7JHc+GPNXDMJbbQEqct4UpJcfBaDG30xA0IaUXKi7W9q0g
X-Gm-Gg: AZFdTZeEUvB+BcpW7PoZWLJF1O4bunm2EbDj/1IkPXnw7zFdt/MKNIDmKYlvtF4KCtt
	PDIxCsWivYShlQ1ZwM3/+Sij8VMWi9i/5lPWq7wg9Yk8r6mvgwEOuuteqTOr8/kaGwTEI32mfUy
	vgL37cdhJX/OSXl3bBMY/yc6Zn7kybKfZIlSOVG0G9ecSpq2S5jGgc2C8Khid1rPydfDttAUAve
	lGMIwGEOfFm268ekLh4ZpI1qHWUMbwM4OrhHgJt8Wt4a67zu9nYYayZOdbrnuvo44Gpih1JWNw+
	dJOsyD/vfm45nYe40r7c2BXrbwH410S9fUSp7lz64/KPNUZUa8WCJEjSoOp2QdbFifRMUX5CcA7
	EoOswHSBXVS1iE8tWCqobGDAatejpiNla52ON6clndLKbmC4w/nTTx9SuzKqxN9wGfUWGmARCg9
	Npqp8DjsP+ucTZxGvD9tJsCixRbYpuQdWcckggCLGHPIvDDVdsm8ZsbdoLUPjIcpdCBjbbLyZWt
	EEDMnH4g3gMt89jDE+Y3z75MCrYOuZ6NjEDkRlyTItgZ/5NAxQcx2v1abdua2DsR7LAD4m4E3fz
	Ar9FXIK0DghmkIV8ATS+3zWmwjFCzRdouZjwHsdHurzH7s9QZvW0o5WULAfchO8CClC8hYxGMDN
	mIxrWKAFFmq+cRcOkVY3n6cBZNw==
X-Received: by 2002:a05:6214:ac2:b0:923:e15f:7294 with SMTP id 6a1803df08f44-923f5c1e92cmr48611356d6.0.1797109744311;
        Sat, 12 Dec 2026 13:09:04 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92405aea83esm1341416d6.44.2026.12.12.13.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:09:03 -0800 (PST)
From: ndokutovich@gmail.com
Date: Sun, 13 Dec 2026 00:09:02 +0300
Message-ID: <71f37a8fb35981353926e21fc25d09ce.ndokutovich@gmail.com>
To: Muhammed Sariyildiz <asiyee994@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/ipc: Use IPC_STAT to get queue information
In-Reply-To: <CAK77STATw3XRBUDBf-yxQYd=Nvins2ue8HgNGDaXgW=rs+gA=Q@mail.gmail.com>
References: <20261101194814.188536-1-asiyee994@gmail.com>
	<0e376ae141a7b8308af63f7c4e3bbdf3.ndokutovich@gmail.com>
	<CAK77STATw3XRBUDBf-yxQYd=Nvins2ue8HgNGDaXgW=rs+gA=Q@mail.gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Muhammed,

Yes, please go ahead - for the code as tested:

Tested-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Andrew already queued the patch in mm-nonmm-unstable, so he can fold the
tag in there unless v2 changes the code.

For the record: tested on 4ec72f133408 (after v7.4-rc6) with the
mm-nonmm-stable cleanup, CONFIG_CHECKPOINT_RESTORE=y and 300 pre-created
queues. The baseline failed on the stale queue stats; with your patch the
test exits rc=0 with no failures.

Thanks,
Nikolai Dokutovich
