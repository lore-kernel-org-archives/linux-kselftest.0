Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573631;
	b=tnt/UJSWZB5SaK6hu/eCn0LSSIO6ewI9ai0KADNH+3qkNQjl/NHWPy+pLBt84PXhQzKa
	 JZaH+RsMmpJg1kgWlDX6iFQj7gGhTB1bYuo6Jb5bFPgJRbYrbHQHuO/6WkDYsjqYsHPtq
	 paudvIyHpN0x+91brhpiEWH0LPgFxuqzvmF55hzfaw4tVPztbIiKV4NJetWkOVTT27xn4
	 T5np+GFgp2dR4hjpACUnGHMjl4bHOAobP/8w7TIs3RnLEx89EIcYxmMh6AaEovACRQiTN
	 99Z/q5LIvySXxi0AEXECK3bCi5KkUMYHexjSaeDrYvYONP6qLpO+mC5+TYdJG6gSaWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=J4zSVJxnc6lX3PPCxziKynUG6lK7pRBLv8JuAHz8lxo=;
	b=1eDqd3IEUe+FZHgwCP179ruwz0/nXl7dpHmpnpRzk8yvUuInnj8oR8y7RbA4DCC5KI9Q
	 +NZXHuWBp8q7KYWpTCgezEV2DCNw6jJ9Xdx0ZmNxoGHrnHgBvj4IAW6n/U0acyIPxFzyL
	 WBYF8g2GZRZCRcibsukViBNTJR76aWabNjSlmS3Hj/w6EirUGXWKJzHkpvTmL/beAQma+
	 rUzOY3tmYBKvibGzuprjyxzNmJoYwGeN0SZ7OboKdvL5cgQ8Wv1jF+nUGYtE1dMPqgDx3
	 gvFBZ1F7ZUkIopg6IvCrpyRlVAjJCiaryencUr93kKVrj9+YiXgSfPqedffRMLajvQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LIFH91Il;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E40606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 06:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6E40606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LIFH91Il
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f048bc09d7so45395ad.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 22:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797573630; x=1798178430; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J4zSVJxnc6lX3PPCxziKynUG6lK7pRBLv8JuAHz8lxo=;
        b=LIFH91IlybynLsPg7aoJ/9yGf/YorMWlDjsaUfMRxayMpombCy6e2+M6hLCHjs6/md
         +vUJ6Gj//AmDiaUyEdaV4D8D2ydikbcMPZ32OeyS3RhTSWC+uSzswAk1V9zz7VooSECE
         PBRxoUBkDPjDakIFyCbOefQMoKYNFtwFevwLmNOK13fm9Zbo4lYUgREKeSgEKrfNl8f9
         AsYh6Z6jho2UObrOBkSjcxtzAYjjqlnWTgww6+Wun43q0HbYyMzFekOF/j1gN+HVYLGI
         AfkTffPfJ9FDRYq7P/tZEfcEDdNpD7uyWFHiuAGdEk6wu/WwGixXBw/xks+oAPs6HLb7
         P84A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573630; x=1798178430;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J4zSVJxnc6lX3PPCxziKynUG6lK7pRBLv8JuAHz8lxo=;
        b=YdJZfGPWJZxMdwW8csl6bwTGIvDmxrpkWlhZV08fUejJ5InruVNJZxyed5i6cQAEq7
         q3YGBEfOu/PWsgWT4Ff8nORGzczge59QpwQ1lt4PC34bHXnyg75kgH1l179ERNXndV4J
         5FM9VEq+qXGBP8mG01ZWm4QFgTbzxa/iZ7EPvKBcb315AMIyebIsCcdikIXF64bzVBqU
         K7Pid2871NH3GN/P6KnXXs98SVwvyKT2iApfZGbMY+z5jM/RRRD4O2PG0ANeF4GeUT6X
         VjqxfscdKKe2PpJJkHI8tRcWp4sAYwN9xZ97IPWEfghYiuEwiRGcb6uyOdDc6lHi/Li+
         8RSg==
X-Forwarded-Encrypted: i=1; AL+hErG88mP0s2y/7IEFPWm0gVsE1QKkaR4x8My2EReE1sDimUBJsJC/XDuglUd31qH5NWdsDDbZUAxyu4IVbFXtmLE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd7X2AzJhgJKLsssZUGvhVt0dNaeYQ62KZiOp4icnwPHPoD2Zv
	uOFTcsaj4Jc8XLVf8AhT59By2XkogS2J1N69/xNGan1/xnXSAtBbwbXQUbXdPw38xg==
X-Gm-Gg: AZFdTZfyqDD380JMEEsGs6viofrUxgi947/JAQrCbH6xMRLoB8Bh4E8GgNnhYGAUfE2
	1gqbW2uY/SxBYVTQJRhuueaLE6b8RWypPxzuaeKH3bL8Re+ItLg2vMi+mHljrUPpi54Li111ecn
	xmG3bFZIl3utpMgOE5pRwGzTJCAklU1eqqpgolq3bpvBrGpYpaeXajLrmqh5pU8LxVayuy42gA1
	lqW4oRPYEUzfEncz5Nibsiv6A6vAIaUUWONfbMaclUc9vpCSm3MvezEO6bxqOEYSrvKdolOqkNs
	+xI5gYLlN6dMNkkaDGRbL+aGKwI0vMfPid6GxIzP8RVdCvnQnJBuHJwBfcrRLHwrkjRKeJKn5Lp
	hnj96P652qGzcPzUrsMw1H450TCMR/0yFv+FSHxuJpFkLqe5UCj8Pkd0wEL5VAaqpWwshzr1Ad1
	KjrdOXOs4GRO6VMl/mC7dpgd+E/rGrhV75ScenlWuQZfUxfmad24hlfz4CFsLL/C45pH7GvAAK2
	Ai+QCJID+PaIfo9Fhn2BUijVNLwRNOX7MGTDUxAsy3zsRanUTdXS7HchANKrFnpxJdo4EZIITje
	BdQKiC+iX/BtPfovMN1x/9Ilp4uAhRgYvDLHs/HWem/N3U0w2knAfW/jGnZ8iQk7Et06gHQK/ZQ
	ZY0bhQnUvnZFG
X-Received: by 2002:a17:903:120b:b0:2f1:b846:7bf with SMTP id d9443c01a7336-2f568a45fb5mr1679455ad.25.1797573629638;
        Thu, 17 Dec 2026 22:00:29 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm86569635ad.16.2026.12.17.22.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:00:29 -0800 (PST)
Date: Fri, 18 Dec 2026 06:00:21 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jordan Richards <jordanrichards@google.com>,
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>,
	Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 07/18] selftests/liveupdate: Support kernel modules in
 vmtest.sh
Message-ID: <ayTL9dJHjI2yjp4f@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-8-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-8-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:26PM +0000, David Matlack wrote:
> Add TEST_MODULES to vmtest.sh test definitions. vmtest.sh builds the
> modules in the Makefile's TEST_GEN_MODS_DIR against the test kernel,
> and places the listed modules at the root of both kernels' initrds,
> where the test binary can load them.
> 
> The modules are built with MO= so that their build output goes into the
> workspace rather than the source tree. The kernel's own modules are
> built too, since external modules need Module.symvers.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
