Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567736;
	b=m3jLj/j8aTOijsfdpQTVrkzKSm9HgF0R3b86sWkPe6dQVQBItrpVFvF58JbX3DO9qFhg
	 zmKvHM2JMVFS5md0Sm2GRVBnLaqw+iOnoXoICnsqthOGrNHojz4w0TrKvdCRcwC3otX6S
	 82RRqpUwwylnstoMUJMrfZWaU1fq1SoiT2bR53mx3Ip6VKMwfQIZvXaI4PJfcytvCawtz
	 K9q0lRAwL3JvQ24jzPH2vtZC+oE8zL04Fkti+wTR/aiqiNWJz9vyZ1v2Vigk4Upr6oGbF
	 dPA7pfiv90hXEyC0JI1Oj5ak0HXezwfvfBqYKczesGBnFRTVNyiuLgD1p2hPI8AfRwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567736;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dH11OLllO7XXPsDlvvINGAx4hdl/CUBPT94yjYcXx3s=;
	b=eRH3e+O16uf2IWXGVZlxjSuMKGpUhzd1OF8smddUq5NpM51ACOarc6K4DtrflPIoO9oO
	 Bne8LJXypnDn0aon3rsEhOOoWiWDDqguB7nNfakkmKGGTxJY/dKEVQrzGfSKeYW0N9jhV
	 k7mYwu8IDscoOCqKhndU2phtqhCowkDWZW0uSaTteBOPJHwogkjyLG5WdcS2Zp0yAjR4O
	 n+n11wrXGfTm+R01rUkldamdh34lQloqoRD/sfSYAh/gYzNlzeAorVEHkVTqFTajxEiuo
	 9RdDZY+z2O4DjQ7gHw45JCvcRdZPGUfhvacEwuztLq7x+0VfjtNUMiyO1jIgGFk5Lrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnEC0GsT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E43606A31F;
	Tue, 29 Dec 2026 18:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnEC0GsT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EB441F000DD;
	Tue, 29 Dec 2026 18:08:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567735;
	bh=dH11OLllO7XXPsDlvvINGAx4hdl/CUBPT94yjYcXx3s=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=MnEC0GsTaApHuYKuCPxpItGG6REovKrrBvH04gQB8Ypu8NOi4CuWfx3PRx6Ru0nDL
	 t7ya6zre5C98GzyrM34Sp4lnpSyEEa0zW6DvPLiRS9fzfTuUXsTPMNdEfXSDlbTTcU
	 O+DppQSJrxrFXA4G34ai5qwrooXnrXv2hBXfGY3K76QIxh0lClr9yGba8igvnKseuY
	 Rb5D/Z0P7rgw0Y4K8J3KUlAFvnMAPQ8RzNGxtYi8/T13x0AGkPO97ZUFcuVFwqjPV5
	 Hn24dip8M21fSYo+RjP4KtdJgwZcinaV/POdS6P2CxP39rctWh18le58D6h1+RXn58
	 VCiLC0wPC4GHA==
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 2/8] liveupdate: expose incoming session state in
 sysfs
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Rob Herring <robh@kernel.org>, 
 Saravana Kannan <saravanak@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 x86@kernel.org, liveupdate@lists.linux.dev, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>, 
 sashiko-bot@kernel.org
In-Reply-To: <9f058b8bf37126f1a03153092c28f2e90364821a.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <9f058b8bf37126f1a03153092c28f2e90364821a.1798561164.git.chris@chrisdown.name>
Date: Tue, 29 Dec 2026 13:08:49 -0500
Message-Id: <179856772922.942462.7085903241980398757.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=851; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=0crunCKglmf6m5E72SMFN4RT6vGOTGi8Qg7bGegjRKk=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrM/cyRZ61ABWXCbQVgpInDLqC0A+duz74sx9XQ
 V27VOTep0+JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazP3MgAKCRC7dyhM23N6
 3r3iD/9TXeBRa4qOlbtqQEbosqUTdd9vlNlfgL7vOrrC7UKtmbc0bWz99piLtw+BVoYmfV1Ab/K
 2kn6zYw4jxyr25bDdTG2LKg03OkxAJr3XDk/OHo4v3Xrrr9w105ttQnJM/wl4VrOPCYCMtIg3HM
 CuUpOsMNfHAh3s3Jo/gHlH/N4fCEVMiER5RholiZgW+7TCl4m44hTrjHc5z+eOGKHsortHOvh2b
 oSX/JK/CNamsMH61TGx7i+zguYhQatmOO9eNriPCaV/2RMvaNrgatbPNCCQph/xGH7FgDfXJNBc
 J5PbO5bq8xRUOhQLXQ6IEmPDILP73uc6UmumOXTTBPERExvyNYOQk9p8A5fD1kxfFM5LJ7HYIQn
 WJjv/tPcW6W7q+9PtYBaZ7IPSAE5kHSIc1AInJf8KFTZEnNhCVYB02xbUzHaTdj06fKTrof9W5Z
 Mg6iklW7ANsgy25UbTzbe58ww8glInfykrhga/mkLaAMDBfs3gltQfCdQum3ZFo6ST/WKStm7k9
 pFCOC7LTsBkTrJbRsDmuO6eVwJuRtTl6p9x8PIuwgAL+jylGoKpmZtogcGaVPw+7RU774cDO+zJ
 bJ26A1RWdFa2GhCS3DdlKKM0H/IBU3/u6L0ooAKtWWqZpZ6GZ93j9wBVKYA7dsSlZft5llGK351
 OfjZqV/JS6TNpFQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Tue, 29 Dec 2026 16:20:26 +0000, Chris Down <chris@chrisdown.name> wrote:
> At Meta, we want to use live update to upgrade hypervisors in place and
> preserve service fd stores across systemctl kexec. Our kernel rollout
> stops automatically when host health checks fail, and it needs to stop
> if the new kernel can't give back state that a VMM or service handed
> over.
> 
> Today only the process that opens /dev/liveupdate learns whether the
> incoming sessions could be deserialised. Opening /dev/liveupdate to
> check would itself trigger deserialisation on the first open and can get
> in the way of the real restorer because the device is exclusive-open.
> The collector polls procfs and sysfs, so it needs a result it can read
> after the event.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

