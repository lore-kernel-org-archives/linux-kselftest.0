Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495345;
	b=e755bqj1crYzb09po0gr2v8poD0xxijipNt1G6M+k6HCsYqb6/XB+p159wEQKSWts10i
	 1ztPgi6ivFCyAWZyYy2TLoHA2LzBMGLojmewmr67QL+Wtj3UmYUB1N6PNyLtu1zzonTtp
	 7RG/THP0G1L5HiFRtLzwnEh/et/CwdyFpDF3jvC3smYsUJj3ojQk8z+8BoDFxqj7uZNqs
	 lAbiT+2aNJPqZS68k6n+FiRI8PAL6KXc8150Uw7G3381XM3VOKKp9LY+/1k+4egDhnmHK
	 sSk/68AaBXErRpUVdMF+MP3zTyHCBuJcCPnoaG31ouTQ5fovC9u6ETXjsMmm521m9CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495345;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o0ZyYfA+IER+H2KwEIUib3zlUXKBN3w5V3NSg/WlbRQ=;
	b=JU2pbFQph3u2U5BkOlOJjvTH+UnC8CGAM2/+uM/LzKNNEP+Q40qfHQ02O1DF+bMsSjX7
	 N5/LoBAUamw0a0Y886chxJCT8INF4K8PDtL1w6nk5CZnuGPlahGw4QtKh0FVw6hAugDwd
	 XHfNVordMQKfOxP5uOZBVkdRFntr+TSqogC68MbVi2JA1IcuLI2V0JDN/vu6jFV+5XuMV
	 p6gWDzmq3cLHf2oMEt7Th57gR0rcnPS8d/ZvUp6ECsSdpFhgoQPZBrS2p6UJWAgxGJCLt
	 UclSZ4+1afco/ynE9tqN55KVx3r8jvJPUqhw+yZG2Rv+sFkJhAn3i1vg+i2XAbLiGyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADNk5PIo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97FB6606A31F;
	Mon, 28 Dec 2026 22:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADNk5PIo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A31E1F000DA;
	Mon, 28 Dec 2026 22:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798495345;
	bh=o0ZyYfA+IER+H2KwEIUib3zlUXKBN3w5V3NSg/WlbRQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ADNk5PIoD+SVtjycX9eeDhnFVHeCScI/moOtoJf3Q8fUMXIXS4IpB8cqUJKTE6GO2
	 iR6Eg/IvyKSCL49mJiJLCRxtXV0NEULefh8JSvFcweQ6KtzO2goyKrRF0vH7D6Fpkf
	 rq3UnYWN3taHxt5c4msUfif+YRQ/Lo1Dwr6gP7b/TPjEuagC2E4tKqPI5a8sazjt0L
	 3WkBAa4zKAPQ499NUNNoYYU3G0LGthwEAcOnZ1rP50HgWPE1bX/oMV1n2sYXGyA3b2
	 6vZUvWd3BzOKqa66djvCtpNthAwtTjicwU9A9+SbO4BYzlCFZY59qoRshc9E6Mn0+J
	 YOBuNoGNmHNrA==
Date: Mon, 28 Dec 2026 14:02:24 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Zhefu Peng <ilskdw@gmail.com>
Cc: wangliang.w@bytedance.com, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, kuniyu@google.com,
 mschiffer@universe-factory.net, nicolas.dichtel@6wind.com,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 idosch@nvidia.com
Subject: Re: [PATCH net] selftests: net: expand VXLAN snoop migration
 coverage
Message-ID: <20261228140224.7649fe99@kernel.org>
In-Reply-To: <20261224100221.57222-1-ilskdw@gmail.com>
References: <20261224091848.37556-1-wangliang.w@bytedance.com>
	<20261224092049.38758-1-wangliang.w@bytedance.com>
	<20261224100221.57222-1-ilskdw@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 24 Dec 2026 18:02:21 +0800 Zhefu Peng wrote:
> If v9 needs another version, I will add your patch to the series as
> patch 3, with you as the author. If v9 is applied as it is, please
> resend yours after that, since it does not apply to net before.

Why do you say "if v9 needs another version".
You have sent pw-bot: cr, yourself, marking this as not really
to be applied. v9 is not going to be applied (or reviewed any further).
