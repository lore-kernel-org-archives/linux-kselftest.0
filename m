Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878557;
	b=Hn5O556/Qu1jMXo3oA+J9X96HlgEVyAXZ1iHMZmT2UQDR3ydiLDhVXj4sadCHcjqEXxo
	 /gSsKYeIocwUN0O/XbEptO0wZb7dx+oj4S1H8I+p1bq892SPab6tXHYO+r7nhDV9XSXT1
	 XFXSp11vzLCmzMHM5rZg4CACqaZr9eIvllE4MGR5OSTwP/+qvnyvv7rrTMWDoNoUJTiuL
	 8ko/asFkBB69SpemARDxEGUSEUZC59O4BMNp7vvOvjBsgpmVt6Tix+scJMZMhi2J7A8AQ
	 I8qSEEkFFhql8JdJAGUA10phL53WUeGzcnphvTPMcN+JCBCaBcAszjSBBoWzrAgL+Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kpg8QcqL1Sl0R9i/7YmTQJmhsCZzei7STQ1bDl3i4q4=;
	b=Oqq0Q9tCGB62eJbMBOTM8iXXcfXVCxGIb/NGlRJB8dnKTXSY6OoOAugN7DLvQL+nHH+r
	 KdYmTNd8XOfwbJuatnX0KitysQR+sASlWIh05rokEMxNHzqOA4QTGyZ0Sqko/RXhCcew9
	 NM15uhDxmEcjjYiGiR4pEpi6jX5NMrVJ3MI+OfPJ4uuTU9Iz3jwxd7RM+vPE1rEWdDd8B
	 ZVT3Nd/1Nzrj0knFlDQ/c6fK0qqHjmMYfKzSFr8M5SGnCutW0V12gf1PdtFvVT+dsQl5o
	 s1kzsC+HT9KrT2pqUlxFlQH3e/pwFSkUA/ENZFPU5gC7f6/g34EpTs3TBCNBp0dyCag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FKvbTkGC;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7A76086CEA
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 18:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D7A76086CEA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FKvbTkGC
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f3f8e00920so466885ad.1
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 10:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797878556; x=1798483356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kpg8QcqL1Sl0R9i/7YmTQJmhsCZzei7STQ1bDl3i4q4=;
        b=FKvbTkGCjEXO4eOdvpBVPUYimUZ7dwNeei0jueYxvOWL6IGxEcDrXefaAApl/OsXLC
         y4lCt48NOG51sqCBQPGFhDztJj5jtthSxXjjDW24QR0cVRjSQ3vtVDO3P0Dgm7t6cO0v
         fn8iKpF2n1nqzyjflNJelyZxsgTd74O66zCcB6m6/0D+7O7pGTEsJrGUpNJkVu0c8GHD
         2CYE9Pm9z4lFBh1YhpUmJtexBYLHhnkYbO/PlMTN5y7fpXp9Obqvn5wAVvXVpFS2VjFO
         d1TVAUxnqdh2oObG0YqfEu0FttGlh4hibL+0dufF+Gq//OuNnq1j/1rwBkIQLjpk6eCm
         xSjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797878556; x=1798483356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kpg8QcqL1Sl0R9i/7YmTQJmhsCZzei7STQ1bDl3i4q4=;
        b=kQC6aR4isDYcdJMb09i8gPxuW3CuMC7xXJM3WFb+T+2j6fXA67JOcmDOTq2zzyf/Yi
         1WqhE4jd1URPzRraET34/18YGxvxMRBnSL4v2GLSXHIuoHHVJPqwmhD1aM2ltGHO1roE
         xTkCSEwG5/WwRyv+J5EENn4fW6IpmJr7FYDCr9s9np8fWRFBKIs+iFj8DsQpwoAiuZKX
         FpmH/k+ftUpy1XJgXIxs5atNbg4lgafAmU44D0hjXtEVDwGPfhAW1CzvrngzKKELJR8O
         JLhgDgXa07Ou3FKAlQUtmlQWwKfi6vKTJjoSovLygXvJjohiY3AO3EnAfFKuIxIcyKz3
         PQ/Q==
X-Forwarded-Encrypted: i=1; AL+hErGjNqPVsgjozXmsxd9HC00FrwVRS2dOFgo6Vf4D5pYrlLbUw9EPoqS4PxGEsft63jt3rTtmE8/d7v2SaSqwI/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYF49Te3bogymSyErh4C8Xd3wn+Ulw0lSfd0VQTuhRjtCjYuUQ
	uKWn0DZZ0deNg9ykRnnIgLRchZVfzE4xSH5YhLIpwLrEP0/Ap1flv+Mx
X-Gm-Gg: AZFdTZcQnHzysngR0gGtP0RmEKafhIjYPEBJdN/56C23K7EbdPJquKHQUEioWDiY1BP
	JOJpa2Gyucdm5eocS5litoYo303raC+yoHEPeUuQz5uNa2xGUT/ijvP9XTWYTkf7fM+GuoJHsyR
	Y27xdDhpA3ebfJRJqzuItyvowTs4UZv8xiDGgtH2Gvv756nN5xrOvMyUEayxn1snvaKwK7KRy4m
	qFIumrVrV5smdypu5eTq0Inf3boGoazc5X1R43693PpGd/o+XF9X3OQ7xV8VW5begtRrJVwD2DQ
	NScrRaH6ftUxYw/SUCGDMtXAZ27bhhlJH70jrz+gQiQ5jDttNbd2Q8J4DG7XVygMJJhD3XiBLa3
	/QgUR6z+EtKJ5x9nfChXetGfSn6Wf8bFOmqJG2xSJ0TogFpeEJr2wd9L7wfOTIfjtKFoIN39wEg
	Y6MJoD+dLFLTZWNCxhY/qyvjugz0F/4qLvJ6tLwB8uLBsGWuZ/uKXcxRpcQOahTKqHHjpHXal6e
	47WGagYo50LS6Yl7aGmK8ITkKSrHInQ3hb5Xd/4mueLYKX1P8Gjj3liD7T64Rj4YTR2d+o+3e/P
	LxRmD6ix6vLYYQit2EO9IkyvQZzxTc1zmkFwrWc5Wsi9S0OgHbQ=
X-Received: by 2002:a17:902:da4f:b0:2e5:457d:6c20 with SMTP id d9443c01a7336-2f7659c4e00mr5417425ad.23.1797878556447;
        Mon, 21 Dec 2026 10:42:36 -0800 (PST)
Received: from localhost ([118.150.29.205])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm20236715ad.64.2026.12.21.10.42.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:42:35 -0800 (PST)
From: Kurt Lin <lylin1023@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Mina Almasry <almasrymina@google.com>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/mm: add a C version of charge_reserved_hugetlb.sh
Date: Tue, 22 Dec 2026 02:42:30 +0800
Message-ID: <20261221184230.3464143-1-lylin1023@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221092342.2c50746d1784ce44c67979bd@linux-foundation.org>
References: <20261221092342.2c50746d1784ce44c67979bd@linux-foundation.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Andrew,

On Mon, Dec 21, 2026 at 09:23:42AM -0800, Andrew Morton wrote:
> I've having trouble parsing Kurt's timing data but it looks like the
> new version only takes 1-3 seconds.

Sorry for the unclear numbers.  What run_vmtests.sh invokes
("./hugetlb_cgroup -cgroup-v2", 2 MB pages) takes about 0.6 s.  Running
both cgroup v2 and v1, which is the default with no options, takes about
1.2 s.

I'll also take some time to go through the sashiko-bot review comments,
and follow up once I've evaluated them, along with any further review
feedback.

Thanks,
Kurt
