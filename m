Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888959;
	b=xnHU2PSpz5ujYDnnj7MRrFC31FPY5JNJc5JN+jMljKYypIl7OqjAsbrg9fgCaxBXxyBi
	 0/ij4LceIz0vfiUIxlp/4SwWsYpbWCfwa2ggA8ARuzbLLhpdtX2GpfUkznCyuNOuydloe
	 Q81MK6rBK1EU33tRa+Gz45K77D+kElH+KNsxBFaoRdQQGN+AmHi58iJXG6aFC5p9n5U/V
	 Q0Jm2wgRxa3gqX/BwPah2Naf9bqYVfdKa1zhzR2Hjv7NxvxAlzSWH9HK6gPj0y8jCwiud
	 zUX5vTKkXqA1AmWS+oTStvKfIVmcAtni21Q+MwGRanAJYC0+FfVLqldJelvOhcpkfKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888959;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5e9Pvp++7afA6xG83JdAasa7bp87HXgsg6Oq2n8OIM0=;
	b=4l+BvxPIhjOHpmp8V/DtL1I6HSE73dcxb1UZ+bf79of75G1dGGngtrO04xI4/IioqPYY
	 el49EDHQJxAovX6OyTGoFVuHUe4DsoCe+BTZWsOav6N+kTtIIRIQqBO5Z9yCVHR1qI/U9
	 fHMRtpIBYylpqE4Xa45UrFhVk9LfHTPuCm1xDTBtV+LvtMUMcWmonI6muNahg3gxaMeEE
	 7uolpjqtLgC+QG3RI7GxozhFqgjdPQ9wPgYb9O3k2C4GsJK1iKn+KlfJhCKu7SI19gMgj
	 ASqcWspKzJS0ybThxTnB6PTW/fudPDnPq8Xg462UhxwnakGNPSoZBlrE6wpwTbL2zXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VshAJsUz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7300A606A69C;
	Mon, 21 Dec 2026 21:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VshAJsUz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11A8A1F00AE9;
	Mon, 21 Dec 2026 21:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888959;
	bh=5e9Pvp++7afA6xG83JdAasa7bp87HXgsg6Oq2n8OIM0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=VshAJsUzfRkSjLzicR2JO7tUM1C0lUnbcqkl7tZgOo3SuN8SsRpPtn1gt7PY5nAz4
	 BH/pvWt7fuCPB5b9Mn77896M+APpC9FJLEQZSduIXzwQutdc+7/YTRR4lz8vZiUFA5
	 mm1z4mAGaN70FhaM2lq1KLur8s6GuQgM5ASKW4gLIuFLzDaFHJvWCflr2UDbOggT7I
	 ZAOqadni0+yTNxZVug9nc0uzUI53FN6YQARZtYZUDjSqq+volGdwxPuexPIqLD0x56
	 baq/r+U4OBA1zMyyHXoNosJS3c3n8PDYxnJOpi6SdFshE3gHrI1wVKdMfSN3jfsI3S
	 9AUh0BcozG8qA==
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
Subject: Re: [PATCH v3 7/8] liveupdate: expose the sequence number for
 consecutive live updates
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, kernel-team@meta.com, 
 Breno Leitao <leitao@debian.org>, sashiko-bot@kernel.org
In-Reply-To: <123b51b4c40cba184ce3a33c5ed30d090bb7df09.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <123b51b4c40cba184ce3a33c5ed30d090bb7df09.1797802756.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 16:35:44 -0500
Message-Id: <179788894485.2551658.2885307550032897299.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=442; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=XVZMJZjLxVD0AFDvk98zIi4Clevjz5LB5VQZsL+jX7Q=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKZu1S7Mds160jkgAS8sGrsH1VAHWo5e0JGTSQ
 QDqE9czNhqJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaymbtQAKCRC7dyhM23N6
 3kkED/oDCEtxecRrrGZAJBF6NBwaq5v9+ef7SYWT0Vfb9Hp/O1weZ65Me1IXCB37bdOkMqb7XbX
 dMa10LKIXGNUlAIQT1ZTxmZF/9m/aDgcfpbeaDmwSU79WaF9XjyTLrB1LdHfddt8C9ZtKNyJcGz
 qZn6oHHACTulLG95DhCYIVCG3idpiQWVSvtT6SEAvKWZ19IQExEHn9E1eThJwkFmM2FWtlhPggF
 3rmeUY5C6VtsBrONL6wdZbM6+WAponcpwbyxbKWpUX6QTDGtxy5kImkmF+r5xaGmPJXOVuPZRYs
 y+H4aUyZZYqeW5dWouqdqRsvUoiR0irhZd6Yc7+daeeov4bhrYRFGzgVgslV+Bwn2IO55rYUsME
 WFzTRNM+fXka+uaWb4bTybcTzhYCveHPOkt4rOmVZXGyiLPatbFAx6oP6dBPxdzUjgHboTiufmX
 /S9z8tZNY1BIncspkaD5DHDVv5qUve6Wg9VxFOV4TVDRRgf2kLk+e9gz1FFmW80XQmCtISIHH5o
 16u/t+EZcMJm2HbMHfiX35JBNLO02uTl2E59XgTqj/s2CvJl6afWTDxwYvTdya1uGy3FR41QDWg
 wnqoKXy6WHxIsfKwz1vigBAw6Lgx5+NheIl3I257FhMiBpUXLuzJL3DMgGjbZlEzAPGFUepWVMZ
 83cFEPSYAB1aZng==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Sun, 20 Dec 2026 13:41:35 -0800, Chris Down <chris@chrisdown.name> wrote:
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

