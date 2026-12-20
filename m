Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802907;
	b=VzhFa8D4jmxFJbdUkBJE9Iw/4zHzyTmPyoPw/FdqyOKNQb08EBp2/PCwrVnY/F0Cmtel
	 uShmoUM+cIJ2rV/NcRFUbjvfkVo5KPzv+zgVdXf3wacZrWtRagKRUe+ja4UljDv4cgAu8
	 kkLaIt174a+pnaX6oudcFKmTvbrS3utPP/tC0wX+KidK0DnQUdKVk5nRzpUiFjC5d0hCO
	 BKdYuh+Hqr1rTv2Yl8tWxHXMQOxFEsRc9kNP+NCjyKNG6AGR2cQT7rVy/Piyt/Xo/7JHb
	 ftvkGudkmeyHg0ckl9zA2gsPjSHTo32fSGz/8+ueUGccHF7tESbISL/jUMVyeHYOsOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=q81Uiz97dGX9QaIN8wFh0TdGTH1G1YmYpIKxWSCfxX0=;
	b=fQz1H4CqixjNt8TqGwCKFE6OTp35s6v+mFmBKMpvzbNGuooLN+09/AX83nCSDy+vHC8Q
	 jbSvnJOBa9FhC1JxmhIkP//CFOUOaqM/YyHIUQ7VMiidSR0VXfcUVjgEwElzXHIZOBe0V
	 3ztAEVcK1h40t3iQebSnOwZg09p07HmusIDBmy0B4rMOr+mYhFpcmbM3isxZkjGhmrvlC
	 mg0hPtNr06G4cOGd6PgH97CGwZqzCKhowX87RLG17FBtACSqpSMvD9dMYeXqPXNnBeWjK
	 LVoyVgd/3M35po6edtFxXUv797u6OvMDWamDdk1hUoRJkf9eb9Nra/pQMqgzLDaaJZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TMUED2mx;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60AD8606A696
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 21:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60AD8606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TMUED2mx
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so15929165e9.1
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 13:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802906; x=1798407706; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=q81Uiz97dGX9QaIN8wFh0TdGTH1G1YmYpIKxWSCfxX0=;
        b=TMUED2mx0UiF0JfDCQBYAXhQqKEL7WRToRMCXolO7a7pyPJwgzqatCMSsVDGjT5qED
         U4pGRhG7q4xLZ8zttw25HuEDewN6FuXQNOLlo/dvxvhYjy1k7kw6GoHl9GL1Zv2kje/g
         +VcrWgwrRtKw5dE1NNE1g/ac7FkIzuxC+G/KI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802906; x=1798407706;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q81Uiz97dGX9QaIN8wFh0TdGTH1G1YmYpIKxWSCfxX0=;
        b=1TtEnTeukafa7r+kgUgsfF+cCH7xKXFLE1JbAvyo70ds7yOHTThyfvDMQU1jiXqXzn
         vhPT/H4C4Wdb3NU4BVO1op5a0qMxie3/o/uoNi1JMXM+ni6JF0LwKW4Yx06hI8d/9gTz
         XrGUb1/PK1prBscKsNNLb1wC9uDNNSMqbTvZCZ0tjFSy6KDt6qXCuofNOCpLU8Zy/dJg
         /E+QaKL1N6G8c1CeKwwkEwMrPTxT/rj44PT++EaawmHt95Q0sGEx+X+SHIxdvnKzXCuA
         1lRLmU9Gmp47PMpWOgaaCevz5PW+Q1KpIiPmO2W0n9PIscROoqz3rY+PWIK2YwHfqT1e
         EnyA==
X-Forwarded-Encrypted: i=1; AL+hErHLTtd7mO79gBdk145WCU/OpRC20iKxq50YEGvOt4ZYjZddAGh89x2QDP90583tucCjFkPZES6yaEEVXaG58FM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyQIV6vxozhwpt6ENU4//L6D+Zbg8NoBIL+veISBHhQIO6aAnt
	svlqqPnBMQnxh3fqEiHZ8DH4p03GMJglSon5zjSvVLSgf4WZoL2fjIvtfJ8qluW4vH4=
X-Gm-Gg: AZFdTZeN/JgQCnVmd4QtuGrHDBMFZg94lYvzIbO7Mc+JsAmJyU+xHw5Li86bxD5GJjR
	DyKiabrD0nZ3oMbIiJWfew70eWUIFYvRqrLnTXYKW7CF3cFGnI5yn2OBCZUv74tVOzfcAnMVgsR
	cLu5w07f0yq333vTZ3mfcDA9Pp+VlSOaW8YngwC7Ush0ne6D8SgnT2LGpZyioNdvUXY/nHuZCdH
	KjEHyalvVJgTATHCPnV+/6DJnlyRwTDJLIrnqoyO8CBM59GMts2DEFM9oX2v3X47yRpUxOlj3ni
	gJ6Oz605mBwjBcB+BpujfH2cfyNGG37sVTiWYGJjDRFV7W5y5wNkF6D+uq0CQDtzfzR2mGgWbd4
	SVADn5+4JLmE2hw3CRFPNi9RBTmZoSG/5tqKOZuF8pEg9WZWQ4TRw9icg8wwzPOswiy3CtBFQCi
	/CcsPIuBi+nVQyoWq20yWPT34xii7j6nkz/4tEJ7PXqkQor2GEdwkipKq2NFEztr7+MgkHHkaxt
	/2vOgVLhvsoLCM+whWpnwCc4K19tyOZ5vJwOSEXwy44c3SN2CEoRSjELCMJWOiudaT2ZUvh9mgR
	ruYnwva3F6NjiuFqgzq3jIUxGlnQ4CIMDEGF3f9b24Te9358UwF65S+TrN9QD3RqFcDeecIvCwd
	6E7e/QfV2+fKP0/6jRHfzWYeoVbbJhrEWf8fjVJKUOIYsbCTQlr+3kjd+YYXyGwFCV8eys8hRxG
	jkxAzpXhFWq3fbqN9ea5AEQkSSxs/30UR1123nHxF9KQ1y3Kz8NGW0Ygi9qZvOzfo+AFqh4UDCZ
	NkfQHrGL48JrQqlW2YofZBs7oUylXOCPvJmJ7wEHEw=
X-Received: by 2002:a05:600c:1f8d:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bdb25815ebmr85091835e9.12.1797802905847;
        Sun, 20 Dec 2026 13:41:45 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm151924375e9.1.2026.12.20.13.41.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:43 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:41 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/7] liveupdate: Make failed retrieves distinguishable
 from dropped files
Message-ID: <ayhLlYZSTkfbe_Ws@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
 <796edd4ceaa5cf5a28403dab816c04c47754c4df.1795857773.git.chris@chrisdown.name>
 <179722196802.970686.8301377917650347244.b4-review@b4>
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
In-Reply-To: <179722196802.970686.8301377917650347244.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>> +What:		/sys/class/misc/liveupdate/incoming/
>
>I would also prefer /sys/kernel/liveupdate/

Sure, v3 will have the files under /sys/kernel/liveupdate/incoming/ instead
of on the device. That also lets sessions/ and files/ be directories inside
incoming/ as Mike suggested which is nice.

>When you send the new version addressing Mike's comments, please also
>use the new live update mailing list: liveupdate@lists.linux.dev.

Will do :-)

Thanks!

Chris
