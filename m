Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865341;
	b=hn706DKfZTyApbc62KNp4XO6nw3ikbKRuI55d94mOLN70a1B8XsZpZQ9puAkaPCJd283
	 iHnDrLIAGBIRDfmnfgm0z4FofvBf/LlZo/9ZjndMO3pGvKDVzlVAippbE64gKG7xk4eXR
	 NMk30Lozwc/DD127RqlmNdLm78KvUIvaIepmppfOHw5fJzuSGdvnjojVwZzMR3iZU5WZ8
	 C9zjTfmAUo1E/9drxxVmxi2PkwFZOeYderhL2/kzPBVei+m9bdR34AVFmeDXWoqkAElsJ
	 lUsgnLMEuSGAVmHXlX51Jb7rzQi3rIY79VLX8Jk8zwlhLoeRYGlJ/BUVZn0YBE2SPSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=9c2HiNddAqetaqsZMJRKcL4AdMZQWVHy0VYU0n0S808=;
	b=pcf/M6WLtsMATUIGIcbHn9rd4sCgkdmywLqk+GbuUyEiWiwgcTN3gZzAWRd/J/wR9umq
	 Kw/bz7MEJJwRXtMrHwoA5Eco+geGYO0oS0X5FlvQ4aDbrVqFHLtsdDO3wIx6kUWL1dIck
	 /XlLFFHPJJWD2EEoUe/CMNXwhze4z6Yp7t5U5T4XW1wiulsda/JsIp3XWFjWygfUL5bgH
	 IYPxJKxKpDvjkI7TnPbmQotNgJk/kt4FC2Cbkwvkx/N07m81DDx2NfIy3EBhK3+2ZR3LJ
	 jV4w+5vfIKpUX+cvbyTVfFT3G38QM4sBMvj8Y8ByJ8Zcq2Y7ZGB7VJ5pg0Qhs7VXcOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UhlXG4ep;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 893D2606A334
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 15:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 893D2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UhlXG4ep
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ed488691d9so2166451f8f.1
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 07:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797865340; x=1798470140; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9c2HiNddAqetaqsZMJRKcL4AdMZQWVHy0VYU0n0S808=;
        b=UhlXG4epN8L3w9rPMQzd60YUlzJvQhMKiav/LOAef3EjoArpkx/XwXVOj25jS/Pkgh
         OOeuK1rIektE/xeGFs77LaxUmHLIngUOy2FhtYkdQFSvv17g2pMZGQZKk3Uiheo2A47L
         RMo6l9r5HBtWgtorh1l2X0567m71evXjXX3jg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865340; x=1798470140;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9c2HiNddAqetaqsZMJRKcL4AdMZQWVHy0VYU0n0S808=;
        b=G5JqllkilkyJJquydyKZ/hWO2wJ2/1+nySSpM3Ht0jvc/52U28kEh3lcK4SRqYsF4i
         o0VcHcS08mMtzHe98ljDE+3EF+iPgLDF0/YRGNhUEZx/jwGLmaOUotDaOL5XidbRliSA
         Cm1WeiE2HQOvZp1hOCVEPUAfOUhSEJWt2xZqP+e0iSpENaYIOjo6osASqlv7d17nuWRB
         /l9yZisR1palVdlFgwsmu7D/2R/hFiMXPO9OOE64pBznsOXWmJ80KAGOUWVwsBPcubyA
         E4pewfVm9rG3qVkoBnvTBg3OqAzK62Dp2kbRNZbQHWUfUVIY/qBuS18q8yc/i2eODdER
         3Rng==
X-Forwarded-Encrypted: i=1; AL+hErHf6/cEZr2E95Z00Gz8hSzvM0jsMrIcJBhaa+GTdE+uqez0QB/lrtVKykJ/Wefr+2ezAZnIzajDFnLY5EKtkCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOhoaX7JXG8Qha5DgP/IxU1t/IjGoN+KnKBYyizUKJc66+TIWF
	n3Q97lMxiptM941iJ9ItoCNa+Kzase3/NudKet1lwWF53qfalrC6myPuTeRirgvL05g=
X-Gm-Gg: AZFdTZflwZKlg3Km2rUBR7+TnNLCrzVYn3QOVaXAcwSLG+HkpIxFI/vJ7UB9Sg16JQ8
	kjlBPWjWE8ygE11KpCRFbhhs1jsKvO6ckuMC5nPtNOfDQmi8gNutwfJEzh3DiJebqasfHOizvYv
	42h9pQ07lwUrRnNkwlPN4rbI9zcUeZ/lSVfwIe3d5hx8nOIS08pHJNmPk+QkfRLUHbWzTw+V0/g
	6gG2L2H9FWaEu3A1eCuPGdKtSPrXkd1k5wJsV4NBZTepWRebuo/ZNv4TjWVeKF5GQY/dzDbHZGS
	i5vAws6TuPFPlXXP15VQG641mFnszSUc6rgq5oyIyfejNjPYs1I/xzRJzJlFRhknEiIXyTVGnFM
	nb6/Fe8eJBbgvhS+nqREXSNHeG5edybDTcZG40UOT8Bona/sz5BGMLVrxClBv2Eaf7wSyXm86yz
	8/Nx6cJaOsx/XBaZwMIJuS9wCKtF0/SEEgieNykNXvjYG21zfEhwGdhZFMO2k/SGBnDWSP+BDO9
	C7YmKEhRhLULeKllnXtwOoB01KuNZV6YL4Kd9maKzKtG0ZSczXvCYFwGot8xzcena9A2oW5ngKD
	48/LSS5qh1U+jrmjEZtFtwIr6NgaAWny/rwOk23q7VPJq3oxsL3Le83d2OUyfN2fMEHAKSPPato
	PCfLSKYy/LpUbcX8IgswODIOs5ES8Ge5ufv04zaju2eEd8MsahtedpXNtbKJ4D7MhwubpOfvrPn
	lc6AQjiDZP/k4nTTNN3Y7o+EpIaPKyOpntWhvqpUH9D68RXCO+teM/H4YOg/0r17bCPTTqrsRZz
	Pe1ypkfmQ==
X-Received: by 2002:a05:6000:184b:b0:4ef:da14:d2a4 with SMTP id ffacd0b85a97d-4efda14d551mr5609080f8f.11.1797865339869;
        Mon, 21 Dec 2026 07:02:19 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f46147sm17848209f8f.11.2026.12.21.07.02.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:02:18 -0800 (PST)
Date: Mon, 21 Dec 2026 15:02:15 +0000
From: Chris Down <chris@chrisdown.name>
To: kernel test robot <lkp@intel.com>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, oe-kbuild-all@lists.linux.dev,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <ayk_dwokAfDX6Mvf@chrisdown.name>
References: <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
 <20261221121842.6RpCe6Ib-lkp@intel.com>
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
In-Reply-To: <20261221121842.6RpCe6Ib-lkp@intel.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

kernel test robot writes:
>   Documentation/ABI/testing/sysfs-kernel-liveupdate:10: ERROR: Unexpected indentation. [docutils]
>>> Documentation/ABI/testing/sysfs-kernel-liveupdate:10: WARNING: Block quote ends without a blank line; unexpected unindent. [docutils]

Whoops, the list in sysfs-kernel-kho from patch 5 also has the same
problem, so I'll fix both in v4.
