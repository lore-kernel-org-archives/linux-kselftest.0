Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567745;
	b=OX8zB3NvTVvm/yPs4JzWTsP/cq3ukATriJg/rUw7BesyQ6o6UctKyq9TrPKUYUs1oMTN
	 pnHQWzi9Vx4nGoiSiQ9BsTEWj48mSY4s/q81Kjbu0oJuOzcJNH6cyAQ5FyYZ750DmyMFx
	 KmUsju/jxKggFXw5DANLaCClqgzIrImRREt8Thuf02/idYCzNsgXKyo7ooKkyLmpRaLxq
	 8u7Ykrmidglc6Z6vPe8haOoC6aSDOnlRyi5VkeO8x6HoNPVH/HYAOWDOD2BhC0wvelSg3
	 xlGmU0IxD4pL0QTNyanqhWMs9wfpgO5uz+q9ESg3RWANDEalWggq725zp6AB9oOxQyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567745;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pXcAyRTrQl6HwRm5Q8zp+PoMqXC8RGFCNQ59541j/gw=;
	b=2c/djylhkD0QTFZN///lazwqfgE6oZH8/coknGzLaPUcej6It6Xizc41gU6Ws4+coBwQ
	 zRhe2pkcevopt7B8VO7P0INy8q1Ye4AGYutTRbRBLoc7JUJxO8AQdWLxqUgWBfb7fy9Wf
	 XtP8iT2rQtFU+SNHhL7SO5A4jXd3k8oW/zBowpGZCu/RmuSMI1cpvrpSUAXlWxPz8nTuA
	 fmN3rSRFf4YE/6IhEB/NYgWnrdXjWdBAbiCzdtmkZYxPJyPpUKOzrEzCne1xuSV9POGpD
	 YdImiqEDflcMscevlBIzoFdP7xmIhP4O+TixlXSy0ZeFmWxRtEcrLdvvpPpdK6/hfxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlqIZJDT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91655606A687;
	Tue, 29 Dec 2026 18:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VlqIZJDT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8072C1F000E8;
	Tue, 29 Dec 2026 18:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567745;
	bh=pXcAyRTrQl6HwRm5Q8zp+PoMqXC8RGFCNQ59541j/gw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=VlqIZJDT/d5FRcRhIg5Tz+3UrsHnVTCF77nd7Viw6xpOBG+qOPXFyet8usZF2oaIY
	 AuQhE4+BSe57NUCusBgymcpu1gPP1GO8xMsQUU1m5iRr5lVVmMzAbr1V0yWGI8fl9k
	 kDNDJ9Oihx9uKkEQBC0vSrSeAAPOsp/SIlGuTxwkUaFaArymPQpOVLwUsj/8oOhmto
	 RyfQUeh1TH5tc6RH+3r2I6M1HvU5XAI+bRxiv3ovdeqru1QqzMew+ICxGpOOzocqkT
	 ba+I677jJulTF+8AdsmdPZoSZuvEtnwuqRmkH9bNhRkZE6vkBEttLghvZSCHtw2gbb
	 lDZU9f7fif3gA==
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
Subject: Re: [PATCH v4 7/8] liveupdate: expose the sequence number for
 consecutive live updates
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
In-Reply-To: <2682c6cf962dd8423b5d49d63a38130cebc72f73.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <2682c6cf962dd8423b5d49d63a38130cebc72f73.1798561164.git.chris@chrisdown.name>
Date: Tue, 29 Dec 2026 13:08:49 -0500
Message-Id: <179856772926.942462.7419849255229414938.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=442; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=C4eEmZZ1Sobe1KuT9NumQzHG7KJG4FFwsXV1u4UAzCE=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrM/c0Ch3oed+yRAOxDwSqXSShGBgLlr+pcFg4u
 OU5aipATvCJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazP3NAAKCRC7dyhM23N6
 3r+AD/wJLqFSjZcRZ1Q/vk4YuaP03u0EUcUzzv/bXYhi2whbeC/AclMmiR+BRJLBGQb84KbnGvf
 JK2P0e3TSOuRCJOkr32Bv6gtn4ivl5JEVx6U1evkT+RyRFDyxZ/7O2zCxxWUs+kO9+Sqw0nkhi6
 P2Nugh/KANBf0ThIGAY5zIV+XwP/GBPwsHJsyrJCIS1CtisYYk6qKdpg+sk77UIKFz+PmVxSBEt
 uQ8t9opvUUNETr77kx8ZD4oeWzSiGWffPAS4BwnHYLkp3+Ey8tdp96aflVLuCQAWPH0DGh6lHvw
 a+p/QrjXpwhXX2HEpruJJyveehZXYhUnpXJ2UkBRn4dD848l2XXFByyTA9J0YPebvXHCprufA11
 SlxqTbdJKD58l/gzTaXMocndXE6Kk1IuzsNTqmIIwybYR01+ynJNalWMa8uwHCWWp+iWmqk9C5D
 uyq4hqOaTzvqog7bq9/ZHEbRqN/HBxgxRxvo2a6MYIkTahMdOnS/aBjwvXntn7vFnyAUV+9dBnk
 P1/bBiswdDJ5IHDreY93ssiTi3GVqfY9cgVFif0eTdK5T5xuh6UqNSZa3AIasVNk2++xzD66cdQ
 ACK817JsMYiYNn5SMQgHWnqigX/oLT5yoxwLqIYtkJ6nL0ei5+EQGLBdsAaEoeBrdAfMwtcq325
 Fczk7aYGVXO0t4g==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Tue, 29 Dec 2026 16:20:53 +0000, Chris Down <chris@chrisdown.name> wrote:
> Export LUO's live update sequence number, so that fleet monitoring can
> compare hosts on their first live update with hosts that have been
> through several.
> 
> We want this because some bugs, like memory corruption, may only show up
> after several live updates in a row.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

