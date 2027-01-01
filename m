Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782968;
	b=dRxO67gVMRgYWAu4CZIyTHyfqVwdr2umDOP9YsByfm68ijwrlquhxw3oK41sxvnuyCdV
	 x2Kv5W3jxz9ZA4YukDHcId9FhVaN/9+vnGNB/DdwP4OqdVzQf6Pwcb8nWSb0nJzSquMA+
	 G3AwISrsMZbvcjV4Xw3xkNlCPuUp8j368vfi8i6SYNXtvP4CbR4lqd5Zkq5iZ4z41VzHl
	 aq0tT5C5QrtvZ2BDmZJVSpbCwRryAnGFq6xwnp2BWCnjzjXIScuIg5DQLLniCJUYe2jLC
	 k3h3lJ/SU0iwvD8T+Gtp6EsX5HdhzW3OlsmbO1WpUQQvkRioom2ShK5RonwlKp0XEEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=aFBE7sbIbLvw/gD6VN1HTd7IkI57DewpDEdgKM0hpG4=;
	b=zrN7xn/dvM5OkwqktlfpeGn8oKgTbCcRu0ww2corx/k+mK50B/gjjGHRYW1RK78Owiak
	 8hOYTXufevMeg+jzFqGnQghOKOiorGS0mj/LfggmaJMVOxOuVWCs2QIeMQMXkyA1z5ukW
	 T97zSQf5n9BwGLKoirHeL0z4fw6t8iaqVdTwpi7iS0AzB+KFhVa8Zu7QzqXUkw+rBiXCn
	 HlgPKWzwHzD2n3/eBkqBwh0SXPghG3LZoWIIITh0rrLvd7t01BXX04zPGYAxUFI6GpI9w
	 JzpkUl8Q90YCV3P6yU9ao8rljnWryExyeuI54CllRG6Hq2e2Pgmh9nsbcHU3xBPk2xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rAAnRY1k;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FEE1606A689
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 05:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FEE1606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rAAnRY1k
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so55014765e9.3
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 21:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798782966; x=1799387766; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aFBE7sbIbLvw/gD6VN1HTd7IkI57DewpDEdgKM0hpG4=;
        b=rAAnRY1k77/WIEIXny665+9J67HeyiJRzqQLLu3vCZHRAinISSXNX2/xS3kTSIiV9W
         yJkCSekWf/GPfNRtmafwBMP36mUeRM7GgRUDzn6IGDgkRurGP6qp2goqgcULO1V5eBax
         bRNvM0SyLlsX2PqkplcmLebnKC7kgAtgQu1Nk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798782966; x=1799387766;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aFBE7sbIbLvw/gD6VN1HTd7IkI57DewpDEdgKM0hpG4=;
        b=bvE2n3uAXt/ErRpSzePdrpftrMFPIAY7VDirgGJS8yz6IusOwe4xnBwtc3NXEI8mRa
         TwAMo6eVbDpBMpOL6VEhet2qDRrM9cbn45SCo3fcabqFs9Evs9TOLOzgv33JN1z89ToK
         Ox0+IdJcr8ah4ErqAZdQavqxg+VP/k4+J9dR1Z6hK6+CO8EDLpo6wMBP+jNvf4h1NCgg
         m/YPNuyPazpavSlq+vsIerYx1fPF6KFZR0sq30O6DWPdrwh7PCe80zuP5Fk35DIPn/Ft
         RN0nA8uQK3sAqhKm4jOBhinEHWReSRagBlt1AvYpdLLGx4n9CgS31srS0Twgf1EvnoLM
         Du2g==
X-Forwarded-Encrypted: i=1; AL+hErFp6JCY8XOBhARO5iSWWJbY+18bSMChugLfYTM0cRhNrSGL3wH6Nt76SPa8xR8m4CTzGnB8AaJbGiqCii/DWdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEG2Pe+hnEuTatFe6kQxobDoDr+EdIf+FYMmZUj957sgVYJJIir
	H/kdcOjKwRWgw9e9PEclqa0t0FMbpm865P1B2gJvltlHCdzRQHtY6yDOquZ6tD+sivA=
X-Gm-Gg: AZFdTZdQj2nTBQxB4cN9SHHZ24X7L7L3bACWAk9g4hxsJkc+/UZcOkU1sRm5EVpYjQc
	objTfZL9A8HUXFWfZWgZ7igT/HwuOfDZPkX7qzGvXm8Kv49IsDxpnlmPJmNxIumd+GxUZiCku28
	DZHwnLTyfQ1a6KPCrsKD1jimkRqHM94BNx34KlVleDplO4oxmzKzXLc+kgD4dvksVM1LWlaWYrk
	DDov0g+r69Ajxzo3zm7glKU1S3jSWBbxkInQYZGppKDc8RYRhIoSTFoi3cY5J/Lq6D0DEDQLnYF
	udzSC5Dv0K3HIM2IkgZ/GiJ1di2ryzUOPO123uwWJvc7n/ZhFErpOP9FDbgvW1omQ5VKmZncKUy
	w++GCZZ3BkJMjnAL8CrkYW2oSGhY4WpIny60ai6Ul5aCUzZGu2QWY6goAnYb4yfqF7C0Em0rYS6
	OWE6O827SRCMlEGQ2oZ1FwIdouC6KtEwT5h1dFnUELaDz7rlRqGSpSDO+LshbQjr+N7RbPtAkpS
	UsySwb/FnaAw/mmNRsE8+sbIo9bmOV4zfTOFPMko+iQiY5nlF6xf1wE6onVviIAEkx58XuRYNAr
	B8dyeTRSUjduymBNMf7VF5BwQJvFv+O6KcbkxAHFHeReCo3bjanfV90jCjrk0+wy7WeZsufc6YP
	9RiwGP3tmIUMdRxd9grguUD4YeqsaimZkhW1OmTdRZOFm+vXeW+b7Oz/9X1OxFbGYRYCYMH7J8t
	6bqo1qGecuwhbUX5AZBwycIZmA/q2f3ZVbJHL82xSBOm8FpXZ3ej7lZH6JJce5rSEtNe2UR6YMN
	JLLKiiaQrg=
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr476461475e9.11.1798782966627;
        Thu, 31 Dec 2026 21:56:06 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm736501655e9.2.2026.12.31.21.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:56:06 -0800 (PST)
Date: Fri, 1 Jan 2027 05:55:54 +0000
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/8] kho: expose handover status in sysfs
Message-ID: <azc_6tdYxOyTBCbz@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
 <6b646775-df2f-47ec-88cf-3531236fb8cb@redhat.com>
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
In-Reply-To: <6b646775-df2f-47ec-88cf-3531236fb8cb@redhat.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Mukesh,

Mukesh Pilaniya writes:
>__malformed__, so a truncated reg or a kexec from an older kernel that
>used linux,kho-scratch leaves the handover silently as none

Agreed on the malformed case, I'll fix that in v5. A kexec from v7.3 should
already read "failed" with v4 though, since it does pass linux,kho-fdt, no?

(I also just replied to Pasha about this in some more detail.)

Thanks for reviewing the series, and happy new year!

Chris
