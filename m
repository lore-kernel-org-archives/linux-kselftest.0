Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798058018;
	b=wAe5mY/qx7dKwpPV7RCCB4q4eHFPbHHtZPxclfv9Q6vmph9b+VphSKHf/CP6WXg5TtID
	 cm75vOO90qcCeqFzxzGeo/9gQeabVfa/l+UvPkmkIGYXzQ4KmV342n22g4msN/lCksD0A
	 5i9e4euezek8AOQhhjiJxAh50UvTSc99fMeRaugmI7mj31PTYDgiSXv9C5aMJs7ERypOy
	 4yOezt9sKgXWcylWNbq/RP6tgvfw9o8Jsfjiz6I0JF72HdGPk6o+hlPJ5FfxpLv0vAZ/9
	 8Qp7XJ6vAzle4/yCgirBJ1Irr1Xs6aNdi131UBfyMQql/HMCWn+AArRRDYtI2DL4+3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=7uYc7FFoxoj9HLQ45U9W4oFLJcmSULQt5TNJvtwy+Is=;
	b=WmoT71+/ASYapQKqgIEn36t0PYJEk3b3WkLOcMfL321yUjUcFt1ADx8HhpgS/etCCV6e
	 ulUGLzGeRzpvRM81v/JQCqGEPq1DlxYB8oIT8nMQ0FcpMkDQ/LLHF3w6vY3VyQXKFCins
	 HYaFFm4n2P3QvVIyHGiIkbsMOyq/hEzaVqF4qRh5ttDNJ89b3YStcuKZ0cSi1WR3X4Rl3
	 +NRAk3wRDZ1ldYl+Dl4mTnax1X4lBcT6XFYFN4M1biZgW/33zMSXCliY6+Dzfmzgb7Nj6
	 67UbAUfWDTJBy9rymogV8eBZvnxwagQrtnx3T4iOzYKk74vUHnB/Cfa6pKLMXVg8Ctg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=k95V5G8H;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0423606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 20:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0423606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=k95V5G8H
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso1575212f8f.1
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 12:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798058016; x=1798662816; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7uYc7FFoxoj9HLQ45U9W4oFLJcmSULQt5TNJvtwy+Is=;
        b=k95V5G8HA4CNL+6YvFBPtO66AEk5vbGY3GqzpYnWiplF8UD7SVI6ACAQV71PwJe8vn
         SbIbDy81OpOMFaZaIeMgFvj2fSjNr9SUqAUoddrS3U3fV0Bi8UgSz8na6vf2fJSZbq+a
         p0uGKoo5ag0iNaLMkcvUv5zgwOZP9fAVTY5NM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798058016; x=1798662816;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7uYc7FFoxoj9HLQ45U9W4oFLJcmSULQt5TNJvtwy+Is=;
        b=qwCZXRM2rw5HJt9ArcVNUE7PB458SO4NZnaLerUGKBoKwfnSXNEgK/F11V5wvWPVLq
         9UC94IfpejYMLG9WkxxWhwxY7N5Y+NW++Jqx+IghiumyTMoSktthylsn0aQ513Vnwxc8
         2UkDw364K1A+rCb9B2ifSVkUpHSM9AzskqOIAaC6UgMokbYag4o9oUAz0Oz4eEzEoDC7
         QIoQdXZjPrqkhfzRfbtAtJacG1Bl9qNmJigjXhsAIRNVFms+NZq4bP1cXmilkI+LQo0s
         dRhglHQe8iHbtoc6i3ISAW7//VIeanmzBB7DMVnhm5tURF8zBnAgtolU5Fri1cBmTS6l
         3bbA==
X-Forwarded-Encrypted: i=1; AL+hErGm79drzl/m/ZMUuGNdVHr5i3YJiSQz6W8x+VDkdfDnhXY36J00ncesmDeaKXUQBaOXiI9DxjuACT0dSoCBg1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfQVt8B8Y2MtT7QgUCfROv3a3QDWutw4ppLYGh3kGNxGOyFJ/z
	NfA/aaG1f5AYSx1vzF9vFrTdVaT5lbLhUPIi+/HKcQPRoVR5jsHPItvh5twO2amo91g=
X-Gm-Gg: AZFdTZfGHHYKEkL2/MlndY+YMHFhuWbDfS1nM4lFaVdT68A1VnSJTCSnhiUrw1BScpU
	n1/v1QkhS09wQppnOWaONYqu3FTllu+Z8YD4WkaLhp83Fnxu1cOq/FD7ky5xogxGHZnU+IGh6k5
	uFmV5XUaKjie+l8vRIfU2jRntRsBdE2Qqgj+mgui+Ng2pRKSnGJU4VRBKD7Oz3U2iWKV9VpBo/7
	xBwujqgEOkMsu9zbkbp1c6+lMXFNL8qb+92WzSOUvBQ9Zmx9RntXOSw8JmMxiLNTONe1HzPaEKC
	5DvXoud2v9/2c5hAF0C0m0Z4e1SnH1J5lbEp76Sy/QEPdzyxYgh08A7uCGA0DXNdrK9Al5sMhJM
	naw9SEscvJQMI73kmpV4IAQ2gNw7FaLlrAKkgcTQLaSODPoeTI57R9bWe7+LMtf4SxQtNCMmS9C
	7LuJaYwDVlitKKW0a23PzJlOdZfvFT9R5EwB2ivbFw+lR+FY7oD/o5EqV20lBnmmTcS7fMcVVZA
	eNInRwVfJtUAWUHaWS2MNENLY8dBEfSUWrzbxr+4KKmgorWAPTdAdjMZCd/rdGvA1p82Gnmdav8
	KYUgyWUcg3X7sAxY2KTs+Y5YHKX9xd3Hazqw+aw5RzObQtx1c3ngKj0tk+zbgwLNX1R0M/1LomK
	21az1c9G2IEMpB9oKYUEVtLkWzeTyDAQfH8IwdI2Rgdod0OltVlZQLT5ImctyMBPRx/WGBwh1+K
	Wcl8BDIa6Yn5oUVRkMS9ueghKSub0LC4HoVLyYBfdjyKlyHWeZtWwb1pLBlqPhE54lUBWOG/8p1
	fzW/Oqo
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdcf8b8dfemr123524945e9.27.1798058015954;
        Wed, 23 Dec 2026 12:33:35 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm412610025e9.3.2026.12.23.12.33.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:33:35 -0800 (PST)
Date: Wed, 23 Dec 2026 20:33:32 +0000
From: Chris Down <chris@chrisdown.name>
To: Long Wei <longwei27@huawei.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, linux-mm@kvack.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, hewenliang4@huawei.com
Subject: Re: [PATCH v5 0/2] mm: memfd_luo: reject seal additions while the
 memfd is preserved
Message-ID: <aywwHKQjFVR8qOtN@chrisdown.name>
References: <20261222045005.1049317-1-longwei27@huawei.com>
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
In-Reply-To: <20261222045005.1049317-1-longwei27@huawei.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Long Wei,

Thanks, I've reproduced seals added after preserve going missing in the
next kernel, and have verified that this series fixes it.

For the series:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris
