Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014327;
	b=CwCb5ezHOzd4dDLEWq+SIek2ZjlnWgsruZa1pIZtRqeo85VfcbbgPyys9oZ3touxy7OP
	 zO8j3d6EgNjslZLVzFWw4urV2CZd1pruzDyJdqajnwi0V+nTD0RW8OM76hBZ+sDe6XI0q
	 M7TxLBSFhH1wBG5jKP7Byl7gxaavyGyAM/2CDyQcZPqI43oe/jgvLGm+AuRCuzIFMRjgG
	 2OGXSQJ6blQ1lWPlp0OWJ8Q7PDY1BCXOYa6J0y/frWZlnjUxBWmtW3fqB7YeLDCf2K49E
	 WOksT1thrMwHvaolhBv8/gAPHGTGFLQPv7cYHL3dYF8qq8hpYCt5ojmtjaWCzMge52A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=e1Mn1tbsMmxxw98dHuyWJBbhF+3OO2OHg38yjRtd4A4=;
	b=V5/zcmfzO3hNro+YqeKCqf2AZ96G6KQpGOiviRrnCrF8rQKjQtIbO0+RHeCWjZ6z3jqq
	 9bYN35cRbADwGkWodRHhsMvhPn8jbH4FqW5fuUy96XL//AvkogA4dAwhA0nYKnt6ayT6p
	 pFk9LKvQ/4NOjfNCxD9UMgiS0PJ/Gohg+RbpMf3ZtTrAVxleidr73C/mvKcYaeVFxs15p
	 adWTgwnSL7bwCda7tNy1DVqGuoshSgdXWRYtTp9YoTnkE0m8Q35T55CEsCjjuGThH58kV
	 09faHYPfG02+de576A5vrMqj+jNhAUqmxBJC0HyITv3YOvfjX36F/vqmBxps7bbUqMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jP2MUx6l;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB70606A31A
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 18:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jP2MUx6l
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f05b465cd1so7720045ad.3
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 10:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797014327; x=1797619127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e1Mn1tbsMmxxw98dHuyWJBbhF+3OO2OHg38yjRtd4A4=;
        b=jP2MUx6lBh7TXW8uciuReV2Ot0RZYZv7XOI+76+fH1K0OM1V9Rq6E8TMZdFCXgwA4L
         df6wY2YXGdK+yaEZUxoDYta81x7Tie4lZUV+Uytto4NpnFCDP/dTEDi72etXX9eluRmh
         bCFWOFV7lb+b4aRf0VAJmfDLOkZsLZPedVOObvv6q25zIav3J+Fc8utbDc112ZGR4LtF
         hFA3q2Ycuvfayj5kG4qoN3z/RGgogqHgeAPMz/uCgmK8Mt+1GoHdlxbXjHiHwt6BTuCp
         jcXoH7h5oj4uxRXJP3p2QQHa0Dlc67bXhFRBs+MNWgvASI1gd1raCC465VAE9OXAIkCs
         Zaag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014327; x=1797619127;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e1Mn1tbsMmxxw98dHuyWJBbhF+3OO2OHg38yjRtd4A4=;
        b=O5qowsTN2CO8DPkQeHQpJXgfuzlOe/jAWyOupkWv5S0j4z+HY/+f2Pz8zJ4m9laFlV
         5jKjNpOXZae8e+sUEGbuNyOVDObPqHydif6qPrTrcZopMnBEcxHJewq7oeb3ywny+ZGt
         F0E3IuMBf4jbZ87dIZIb6Zf6IDuiu0UaUOV5syQby8T64ImGftJr6zDf/iykkQPME4gB
         VufDoJY79ZxdPRh07LWqt495hMFVKVZI1xNPgbKTIsJi699vNBocCYkN4/8Vyt7rhXk7
         VSWnyhxRN+nnijhWhyePC28qo1xP4F6da7fkpTqMTASaMFRLyGi69naBhXTaaw6qYkHP
         jKiw==
X-Forwarded-Encrypted: i=1; AL+hErEP/IQxwA7ARdwzQeNTCeVW7nCxqmqaz+41D3HaJUzZA3851LbNr/eKqZcTwyV/jzH0/m2Wc93dllexCSze9uI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOr+v7Gaj8rwEfx+ziEFC0p51oRem20JOX+FPv5SX0xNBGesGX
	MzrLD37UHRezEbNVISOAaKMi2bOAWv0ngieBa+jwdqMZtT+Zd4lXY7fsCTJ2vROFRJU=
X-Gm-Gg: AZFdTZc6UhiM3V/+4DDE8/MYGqDjEfSqdSbmgFfrdG4YCee4uUgklyWqGUwLYzjU4/I
	xFkMkR0Zc3jVoi7nsmnFWQ08pwtumfVJRhnMS/Ola8fsmQg9984e8HrXwLiNmnCAi+Gv+3mCfEs
	+hzra5QMAOjCVCQohPicVdN/pulrYPu839IbRI2KT6fN0QMz2CvdjjaKoPM2CHWjwSgAhTvzmBt
	EoRDLr4iuMzxT96CPH7P9SNxfcB9x0rTkOSRacvKCDpAl0SKzuVrHTxOpIT6r8cJFfcjv3XKup0
	RrvWaCub8cVNCNBvo0UZl9rj7gZnvZZBcLJ2ALENNJmBHt9UgC/o1XiU+KabKUsk9YiO3RbnpHl
	P6kpezgzWtmnhGjZKRY3OQmUt+oH7GF4VQbOPMcv09LcPkeFohjJby8dtumDxoZGysKnAvzMxq9
	T9DINakwJCqPK1GL/F+46cVZiU/aj2HQl2iIErI1uL0RYKjsWYCoXyseQYEDwnVy1TkO0HKaBuA
	eb7z97a4q1ddK1/nk4rx9LUNfJqSvt8dDy7lqbppQyLwh2JK1PM/XPf9VNftKyYgi0bS5IjMQEJ
	dNs4oV30cAsDUYx+zDGVLPBJk4SHDWuV/WrEp1G+d/umyPWw8E8mZyudZThsZ8HXHcgHS233Mao
	nRdaMYE4CLiSwuomx4T67gyr6ewI/OVewJ4jAx3pei6dMew69
X-Received: by 2002:a17:902:c950:b0:2df:3b0c:a6a5 with SMTP id d9443c01a7336-2f47b58500dmr36872125ad.9.1797014326722;
        Fri, 11 Dec 2026 10:38:46 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b8413sm23549165ad.75.2026.12.11.10.38.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:38:46 -0800 (PST)
Message-ID: <1d84211d-e593-4e2a-9c46-6241ae889c48@kernel.dk>
Date: Fri, 11 Dec 2026 11:38:45 -0700
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jens Axboe <axboe@kernel.dk>
Subject: Re: [PATCH v2] vfio: selftests: Add NVMe driver
To: David Matlack <dmatlack@google.com>
Cc: Christoph Hellwig <hch@lst.de>, Alex Williamson <alex@shazbot.org>,
 Josh Hilke <jrhilke@google.com>, David Matlack <dmatlack@google.com>,
 Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
 linux-nvme@lists.infradead.org, kvm@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261204015203.318020-1-jrhilke@google.com>
 <20261204082456.GA17602@lst.de> <20261204091115.6a24dd76@shazbot.org>
 <20261211161142.GA26447@lst.de> <DNI4AKYE1PJ0.31TGFTR8ZY1E0@google.com>
Content-Language: en-US
In-Reply-To: <DNI4AKYE1PJ0.31TGFTR8ZY1E0@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Fri, Dec 11, 2026 at 11:33?AM David Matlack <dmatlack@google.com> wrote:
>
> On Fri Dec 11, 2026 at 8:11 AM PST, Christoph Hellwig wrote:
> > On Fri, Dec 04, 2026 at 09:11:15AM -0700, Alex Williamson wrote:
> >> This is a device specific selftest driver, not a general purpose
> >> userspace NVMe driver.  We're implementing low-level tests around
> >> DMA memory copies and interrupt generation.  NVMe is an interesting
> >> device for this as it has the potential to support p2p DMA and
> >> migration.  It's also ubiquitous.
> >
> > As have others using spdk.  I'm not going to force you to use
> > any particular infrastructure, but please do not add a user level
> > nvme driver to the kernel tree.
>
> I'd prefer not to depend on SPDK for two reasons:
>
> 1. SPDK is a heavy external dependency (pulling in DPDK, etc.) that
>    isn't generally available in distros, CI environments, or
>    cross-compilation sysroots. kselftests need to be self-contained in
>    the kernel tree so developers and CI can build and run them without
>    external dependencies, across multiple architectures.
>
> 2. More fundamentally, SPDK owns the VFIO/IOMMU/DMA/IRQ layer itself --
>    which is the exact layer VFIO selftests are testing. Our tests open
>    and drive VFIO and IOMMUFD uAPIs directly (testing all IOMMU modes,
>    specific backing memory types, intentional DMA to unmapped IOVAs,
>    P2P dmabufs, wiring specific MSI-X eventfds into KVM guests, device
>    resets, etc.). We can't hand SPDK an arbitrary VFIO device fd and
>    IOMMUFD IOAS and ask it to kick off DMA to a chosen IOVA or fire a
>    specific MSI-X vector.
>
> For context, tools/testing/selftests/vfio/lib/drivers/ already has
> similar minimal test drivers for IGB NICs, Intel IOAT, Intel DSA, mlx5
> NICs, and NV GPUs. None of them are general-purpose drivers; they just
> implement the bare minimum needed to kick off DMA and fire an MSI from a
> real PCI device so we can test VFIO, IOMMUFD, and KVM end-to-end. They
> sit behind a common abstraction (struct vfio_pci_driver_ops) so the
> tests themselves stay device-agnostic and can run on whatever supported
> PCI device a developer or CI machine happens to have.
>
> I asked Josh to Cc linux-nvme on v2 because this patch symlinks
> include/linux/nvme.h and we wanted to make sure the NVMe maintainers
> were aware of that dependency. If you have any concern that symlinking
> include/linux/nvme.h creates a maintenance burden for NVMe, we can
> easily drop the symlink and keep the small set of NVMe spec definitions
> self-contained in tools/testing/selftests/vfio/lib/drivers/nvme/ (like
> nv_falcon does), so there is no maintenance impact for NVMe.
>
> If your objection is something else, could you elaborate on what harm
> you see in having this under tools/testing/selftests/vfio/?

Going to agree with Christoph on this one, what's the point of this? I
checked the commit message, that also doesn't explain WHY this is useful
at all. That's where I'd expect to see it. Also puzzled why networking
has added a bunch of those, but don't see that at all as a reason to
proliferate that.

-- 
Jens Axboe

