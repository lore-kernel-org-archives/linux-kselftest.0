Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888952;
	b=17+cuKCNtBPbDBMB3R6RFevfiuZ9d9r54Snm6wGwNmwuz2DD5UjxZIx9o2/2nYQoYtdL
	 S0JIIVTCJ0tbffWVpVotwzPBXovwemJ4BdHHPc9wT6yNbc/OD/dQmSC0GVXA06ukIIIh+
	 zdjhO7JjsdSevuvY39L8/gSEufqGmWKhOeR2bRC3YeVP+lXVnKl7HsmndiI9Cbe+Q6En+
	 EMGZujaUsgQBWw05PyiF1A+M5coKDXYAm9ekKM66wuVrD4SPaRo/6MzR7q68zxarTpFMv
	 IUTqgCBu6WlL5CNQi3ltoWFcYNoN8Fedgmxa6uZL4xZ6oytBsBsBCe50BCkC9z7K/jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888952;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ngi7yMVUNTOQJXVJNAOlLGPegoXTJxuvoKPC5WbN0T0=;
	b=2TNdrgHH7vJja6xHLQO6qAC0ay/zD1lhLJvEajX0IBiuvel7GHhUyhs77eakxYcXEXHo
	 2hOBbfMvsQRyK63GsIaAzcpoqTgbFByYMNbVP1EvPisTyJf5l7yMQxanS3V/zKs3nszjj
	 cOzVELRIHo6ROF/dxh23N6aTW52kk+lrESgIdkIGVdzFhzc0pdDVmd8UyE00pazd7YLvv
	 2JJnLKPZULJViSMrbc/32kcaxaNm2nU90HKcU4JsFmPr1Do9XP/DKIz0ANrJRU9OPvCKP
	 OG9OUdYglChFfiwB/1055U2BX3N8snSi9Zp2toE+3Y1jfLbxkwC29zSqUyBWRjrRVoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKbWE4C5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196E9606A31A;
	Mon, 21 Dec 2026 21:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKbWE4C5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2E971F000DA;
	Mon, 21 Dec 2026 21:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888951;
	bh=Ngi7yMVUNTOQJXVJNAOlLGPegoXTJxuvoKPC5WbN0T0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=FKbWE4C5ppedBetCw2msgCIzLa4FZ7u01+iYARntENHwkzpd9AzQFqAYKLt26NszP
	 vwCDzn46w2DyeA5Weh+rzeQ7YKZyEAdI4SqGfs+RPu4g9rv2PgsKE4pLfK5YgpOhmV
	 txYlc7o1VjWjYUvT3Kr+iwFOn0u+LZ6MXNvtiGTzRxNmYwROt5q0opl9K/7joXeBpP
	 ieSMntydXyXi0XhHoovxi/KLeElwPAcaI3YBWOkVm4AqcpPIum1G0yl0TlDAD+qGjB
	 uM8bcLXXwZTYBuDZbDUsVbr2k98JpP6o532I15EOPASiJXbolHj9AOQcn8zL7uzPJ/
	 VOOSJKcOxS19Q==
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
Subject: Re: [PATCH v3 1/8] kho: reclaim the metadata page left reserved
 after kexec
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, kernel-team@meta.com, 
 Breno Leitao <leitao@debian.org>, sashiko-bot@kernel.org
In-Reply-To: <305c0baf2b275db438dd4193136b03b3863094e2.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <305c0baf2b275db438dd4193136b03b3863094e2.1797802756.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 16:35:44 -0500
Message-Id: <179788894483.2551658.8542818051030492489.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=516; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=2sN0fpY6pu68HIy3HIQKHRDYOJwNkdiUFEhSuxcUUXQ=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKZuynt+KEwJdmEIj+uX5KAdKeIM7waV0hCAmd
 F7mpz9FGUKJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaymbsgAKCRC7dyhM23N6
 3mmREADDOjUFEnyCGoHVPugbaD7+MhKNifei6UDl8TtlA5EM5t/b3/kjkjgNUGEYOfzesxu9JnX
 lpXP1k2vKWzjheIerkX6YeHpV8jI/8xQ74GEDZAaXbKlxJRTBvVZ7nM4X7LHVQeH8CAW7LwCrw8
 Ej5CgD3tVoMZUt9J15HoiXtY3a0CG8JY5hUznVW5aq8kW4gY7Nx+zoFWmy4qN25G8f57jtNq8iq
 gv7XH8+QwEwzHl4m7kXMTlLhl+lzlGiN2HTK0Y98PzFVJcDVXr/D4LwofSkGttAe/Jd+xqs3sBf
 frvh624WHAbyEqrEi7hAVuVFdb9wSjCYMcgJL7MC7vvZHkPS9B69GFohm2lCrOiZTl6nzSlFF5H
 aN2gki8qkQmp83fbWz5yLLZpYQKhIswmc09PegkKz5/MGZO0/N1S7p75+Ql5P/ajRLGjxcPYt7t
 d8tQxwSreEx9YNDwAWIq6/nuefPo1GSjgzYMXcmNZDnFvhZV9JKGGQGE0SDDGwVmqW45aWxRpFB
 tKxcDzHU/yuc9to1fR6yWn9w1pn2rKrtAcz1VvkDsiXGZPopprpRnly1FYhyWJw0KyJhhY6B8sW
 /HEQVCG5YhzxREW495Uv3/AtFVpwUOze+4Y8tQGVVXgfF8O4Bb3W+2MTK015JRNnNI3UhjH9ygo
 eo5G9w313J2r1gg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Sun, 20 Dec 2026 13:41:16 -0800, Chris Down <chris@chrisdown.name> wrote:
> After a KHO kexec, the new kernel keeps the page holding the previous
> kernel's kexec metadata reserved for as long as it runs. It only needs
> the page once, since kho_in_kexec_metadata() copies the previous release
> and the kexec count out of it at boot, and nothing reads it again.
> 
> Free it with kho_restore_free() once copying is complete.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

