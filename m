Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015979;
	b=vDacL3QvgaKs9rsrl6RJQpJWs/sNoJNlxh6UoVgPpZEc1UrT3EQsMKVJHLNSC426z6bn
	 CS/QMx2nQc05K1USM2RrdNGU4lV6/wyykMDSc+JizPPbrH51ku2huRaHd7zYWgFKhLykP
	 mBwZYagtyYAOM6p3rKLQT5Mge7wsWVEFOXcbuN0ojyqae1GKwBSd1FOt5P2RClKv/Ylyf
	 fM+ZONDsNsXEZcwiOhfMnfSo5E9WZ/TESEoQBgInhA54WoQ5jv3dXQSLtR50Yg1jtYElg
	 td0RmuVvz+K4WikM7Xvmxbcq7CfHdjpNzgmpycdT20v6aTWXuQeHYx/mkh5mohl9fHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=wMjkPrIJCWSdriHNXFEqql8NyOqBbeXOHXRik6zXWco=;
	b=Y+f3yUGL7TUFbw5rZFYjHPQopR6skSRy+k6gMGY594pvUkJj1PVhQvC5OTxG6VJNDTzU
	 DSqo23YFN3g2FpHQiC6Gluq7yVurWY8sNCr6S0ZaXWEkmjdo7dtvjGYBM5I0vW84wBiZw
	 vhvIIKTxGYDPik4Fvt4VnUUy5xVPo1Ok6qS+9WFCWgZ2Y/1PPZGsNmn5VBlwt/1B3/KEL
	 Tc4wTq7uP8FzyGeFfa9HZGfOm/pY51KopwkbrJxoYHLae92AmGkrQR3xKWum3gjd8hAj2
	 ZbptDjOPV6V3RL7Gna/DIvBpJUB2HG/ooIw4rsQ83wUJylX6CjTiaVy4cL59cjlmiZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XU31C7xL;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED56606A330
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 19:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED56606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XU31C7xL
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce19ef05986so383715a12.3
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 11:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015979; x=1797620779; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wMjkPrIJCWSdriHNXFEqql8NyOqBbeXOHXRik6zXWco=;
        b=XU31C7xLyzftPfCV5SVYu24dtTBNcvoA8knWxryOqSV0r17YS7Djcwn/nT3UkzNpsN
         Lyo7r8O/Zuwzx16FvCSGOvaIatKALQ1DessAQUPSBsqL+3CkcxXWC76SV6BHWdADWI3r
         yhhDz6795qvXMEaVq+sJAMXON172aRRHMLjy+obBtmWB/e3w5PzYr/zKsgV+M73izdJS
         DTV0duneV55T3XW//ZQV6GiH7jbHQqbNwVGZqOvp/4850G6P89Cq8lZusCB2cv/7E933
         7INv4q82tk6RTr+vkVqKVEN0unDbwIT42PnsemYMoEdf6WQAXwI2+kFBap6Ma4JjzHbg
         8wkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015979; x=1797620779;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wMjkPrIJCWSdriHNXFEqql8NyOqBbeXOHXRik6zXWco=;
        b=CqFOndm8yFmOpeEoLesBJ0nLVXNcxXf/lOtrAQo9nHbsY7EQl47BqSCBnU3E6376uV
         3WcWD5lN1q+07Hhe8bqv3ngPiv64W4+DAUfrckyvhiQkBcRm9WzXxuVy6PDL8eVJMrUU
         PItFlckdttKzT4LhNYWNwqrZa4AVA0xG4PaWiIxYDELPS9GLgLRg/js4NvLGzx409Yqv
         uJ+Fam+b0yZfTIn4UFEu6+319y21y7nxjF0PU28UUlH7IbisqUYFmrR0npK7OMjLFlJ4
         euUVcSK1BcbOGFz6YazbB+Ep239rkuRbd1G41XOMEgmIoHuGaD//9jJr7wIOZmrVT9kV
         TpKw==
X-Forwarded-Encrypted: i=1; AL+hErGf2zbUOtL8IsauPA3HeyQWAhSi7bzrF5FsA1j0MwMTlxDB1whuJC1arh+r/Zxo0s7cf1/tJlUeBN1AG/dW3jQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLtHAuJ3OurIBy7w7eg1S1rX84Oq+m8D/+Ur8e4o0JN+WzkZja
	TMu6trZnwu6iqczO963TmQmduoXm51sRwQ9adZ53dX2+961XIdVUSWVnzNxjbvDfpw==
X-Gm-Gg: AZFdTZcNn5sKX8T8JuJUOXB6N0z1kJxdzULjUIH5LAymIT635GYwWFep4S1d6HHH81L
	7palRXC/Qp7itwIo7zg25vOf65honUgULFKp4QB19raKgkVkjFaZE13B6r2IOytK/+mZIJWGzqr
	nuOKxi9nBpCSFl8ZuKItj3S6ck5MicLMz9GTqO07d91rVU2tD4F4QKR89YI8cK8Y9cA+PDF4QHP
	q/fPbSzZj4BAxar4VSaIj14dQ6Ar06OzEP9E+qxmdMq1hHKZYSYaTW/tAGSwKltCldPgzObyA5K
	zB2D9ER4WvTcCVQ0TEh/7fNh+iFdwmPVa6kOHQJawWRkjDCIU+GacoyarIvh5dzfh16ly8V0iSh
	N4MpUnmU8V6xjvKI/y5KcETV1ELgSiCiFDMbojK8F+QKnEbUaVMIgbW2qEiCgWLELRhZtx7GQxc
	go+uI13wpZMR+YvKfyuk/CztmIs7E4ZIsMjabWajHkSJyzu41G0hbr6IDZpDXztLElDhvZEWvqJ
	rrfqzMt8663LWUhg0FpJj0p7uYLslEROFKexT427GQAlLtXcv0Y14ob+crQsApS/gxcKSCm7Hn2
	Y0sbShma+h/i3TAMtBCETfePPWTPuuJ1Xjq+FRJa4C6k1TYcPISKiqwzPHNJ6MTZ/EKQcmM1kQz
	QBYQo5ZcDvA==
X-Received: by 2002:a17:90b:35c7:b0:3b8:7038:f234 with SMTP id 98e67ed59e1d1-3b8ba1c734dmr2801764a91.2.1797015978399;
        Fri, 11 Dec 2026 11:06:18 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm4899854a91.10.2026.12.11.11.06.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:06:17 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 11:06:17 -0800
Message-Id: <DNI4ZZ9P0FC7.1U8ED3BZ4FCMD@google.com>
Cc: "Christoph Hellwig" <hch@lst.de>, "Alex Williamson" <alex@shazbot.org>,
 "Josh Hilke" <jrhilke@google.com>, "Keith Busch" <kbusch@kernel.org>, "Sagi
 Grimberg" <sagi@grimberg.me>, <linux-nvme@lists.infradead.org>,
 <kvm@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] vfio: selftests: Add NVMe driver
From: "David Matlack" <dmatlack@google.com>
To: "Jens Axboe" <axboe@kernel.dk>, "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261204015203.318020-1-jrhilke@google.com>
 <20261204082456.GA17602@lst.de> <20261204091115.6a24dd76@shazbot.org>
 <20261211161142.GA26447@lst.de> <DNI4AKYE1PJ0.31TGFTR8ZY1E0@google.com>
 <1d84211d-e593-4e2a-9c46-6241ae889c48@kernel.dk>
In-Reply-To: <1d84211d-e593-4e2a-9c46-6241ae889c48@kernel.dk>

On Fri Dec 11, 2026 at 10:38 AM PST, Jens Axboe wrote:
> Going to agree with Christoph on this one, what's the point of this? I
> checked the commit message, that also doesn't explain WHY this is useful
> at all. That's where I'd expect to see it. Also puzzled why networking
> has added a bunch of those, but don't see that at all as a reason to
> proliferate that.

That's fair, the commit message could do a better job explaining why
this is needed.

The goal of VFIO selftests is to test VFIO, IOMMUFD, IOMMU drivers
(Intel VT-d, AMD-Vi, ARM SMMUv3), interrupt remapping, and interactions
with KVM. Basic tests (config space, resets, mapping/unmapping) work
with any PCI device, but PCI has no generic way to trigger DMA or
interrupts. To actually test DMA, IOMMU page tables/IOTLB invalidation,
DMA faults, and MSI-X delivery, we need a minimal device-specific driver
to program the device to issue DMA and raise an interrupt. The reason
we've been adding more drivers in general is to enable more developers
and CI systems to run these tests on the hardware they have, rather than
limiting to a specific NIC or accelerator [1].

NVMe is a standard PCIe device that is present on almost every modern
server across Intel, AMD, and ARM64, and supports both DMA and MSI-X.
Without it, most bare-metal machines, especially AMD and ARM64 hosts
without Mellanox NICs or NV GPUs, simply can't run vfio_pci_driver_test
or KVM's irq_test at all.

[1] https://www.kernel.org/doc/html/latest/driver-api/vfio-selftests.html
