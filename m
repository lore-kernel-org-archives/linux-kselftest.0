Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440608;
	b=3ptOUUc5JSp03Hsq6JfWWSZqzVjEawJozhBVDlDmJVV05jk4utvUdIrGROXUdbu9K2Ea
	 Gxdg4W+JIFog2HJ21C/lUbEn6fehogEGJkNcDw3e2lq0as/ZEc47K7FCEUWMroPK8o85V
	 WOofkeI5wZqleQ4n2CpV3AUs3vY5z4xn5Tw3frFSgMdtxbIBTY/OGK9fj639XvP6+LAVM
	 fn4uFPw8VxAWaFlfwpHHyaIuhiQD+NNoXx29X5HFWIRwUqsVmHuOXFd9PDEyU8XaWNYIt
	 RFBOqRvn8bvHfSUiT3E/N/2tjkyx3x0FIv8fJ6ULdhZgNdWTyuGIUuGBEMNhwqJtxOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440608;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wPGCyk7iaYjUg5nA7anQCp1jN6DWahMaf8+OGH7SClo=;
	b=RGZwD19D3Qa+3xoxcCYrL3A0U/qN+j62nln4/0agcyjQS10yW8LNUBjaVPDZqC3MUer7
	 TG8bIQTAcwUVVPhuocj0X7HmPhp11dQppgkThk5i7aANZoFMzJ6EFToAUKeGaU+Wz/4iJ
	 Ki2uoHknWZon8oiFYANIFJ5In317IGKkuXEkbKylnd525jrgs6m+4bGb26C/jkCyWiC0l
	 9BVoPJL7pyDIust61UHp8BY/RNBLzs8jyIb2hoTVMdG1zYMg4UdhDxC4CjGdf5C3FDlAt
	 4kc2R4TfjRj4z8j2BtUjtTqfoUCEwA4kO+WmeV4blNv2Pn95HmSuCOv81X35+caPN6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKMqArxf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58727606A68D;
	Mon, 28 Dec 2026 06:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKMqArxf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 640F31F000DB;
	Mon, 28 Dec 2026 06:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798440607;
	bh=wPGCyk7iaYjUg5nA7anQCp1jN6DWahMaf8+OGH7SClo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hKMqArxfrt32e/Ocv8ZvebdsHR7MYAmynkFVOyoxEcyEDIuDE75H3sVF8MbJ3ku7K
	 qlNi+i7Qmuldy05Ial+GDx1PUCuPe1U8eJcCV6Udn1kN4NLD9HYjDRTZoiR+UDBy1R
	 /MMLGDYGqk9uVEqFrU/Fd5Vm8OViNVgAemsFA1xAgncaOdbtizwIhtvoUjugjw0N6X
	 lo/gld+FHNaC2Vodx3nMJXfImG9U6XegGjgSrtx4N8ZUOSrbFHwS9iEBHPf89YmhKz
	 CBdXKe+2zsZ7RaTVIg7NcQMJzaKcuaC9qhplGAJL+Rgar6hX6n8vcmmDK0nHiU5LZu
	 dSR0dxkZHirEg==
Subject: Re: [PATCH net v2] selftests: net: propagate arp/ndisc test failures
From: netdev-bot+sashiko@kernel.org
To: goodmandqp@gmail.com
Cc: netdev@vger.kernel.org, hangbin.liu@linux.dev,
 linux-kselftest@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 shuah@kernel.org
Date: Mon, 28 Dec 2026 06:50:06 +0000
Message-ID: <179844060699.179043.2237876538946117834@kernel.org>
In-Reply-To: <20261224065001.652-1-goodmandqp@gmail.com>
References: <20261224065001.652-1-goodmandqp@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (2) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] A [FAIL] recorded in EXIT_STATUS can still be lost before the
  script exits.
- [Low] The `help)` arm of the test dispatch loop in
  arp_ndisc_untracked_subnets.sh still runs an unconditional `exit 0`.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the script
  ignores failures of the step that sends or waits for the packet.
- [Medium] This problem wasn't introduced by this patch, but
  arp_ndisc_untracked_subnets.sh leaks network namespaces when it aborts…
- [Low] This problem wasn't introduced by this patch, but the
  prerequisite checks in arp_ndisc_untracked_subnets.sh do not match the…

--

selftests: net: propagate arp/ndisc test failures

This commit sets EXIT_STATUS to ksft_fail when the verifier in
arp_test_gratuitous() or ndisc_test_untracked_advertisements() rejects a
result. It also makes arp_ndisc_untracked_subnets.sh exit with the aggregate
status after all requested tests have run, so the kselftest runner no longer
reports a pass after a printed [FAIL].

> diff --git a/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh b/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
> index eef5cbf6eecca..f8f020264f2a3 100755
> --- a/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
> +++ b/tools/testing/selftests/net/arp_ndisc_untracked_subnets.sh
> @@ -151,6 +151,7 @@ arp_test_gratuitous() {
>  		printf "    TEST: %-60s  [ OK ]\n" "${test_msg[*]}"

[Severity: Medium]
This is a pre-existing issue, but can the negative cases print [ OK ] here
when no packet was ever delivered?

setup() and setup_v6() both end with set +e, so errexit is off by the time
the packet is sent or waited for, and neither result is checked:

arp_test_gratuitous() {
	...
	setup ${arp_accept}
	ip netns exec ${HOST_NS} arping -A -I ${HOST_INTF} -U ${HOST_ADDR} -c1 2>&1 >/dev/null
	...
}

ndisc_test_untracked_advertisements() {
	...
	setup_v6 $1
	slowwait_for_counter 15 1 \
		tc_rule_handle_stats_get "dev ${ROUTER_INTF} ingress" 101 ".packets" "-n ${ROUTER_NS_V6}"
	...
}

For the accept values 0 and "2 0", verify_arp() and verify_ndisc() treat
empty output as success:

	[[ -z "${neigh_show_output}" ]]

If arping fails, or slowwait_for_counter() times out, in one of those cases,
the case still passes and EXIT_STATUS stays at 0.

Could the script check that the gratuitous ARP or neighbour advertisement was
actually sent and seen before accepting an empty neighbour table?

>  	else
>  		printf "    TEST: %-60s  [FAIL]\n" "${test_msg[*]}"
> +		EXIT_STATUS=$ksft_fail
>  	fi
>  	cleanup

[Severity: Medium]
This isn't a bug introduced by this patch, but are the network namespaces
leaked when the script aborts during setup?

setup() and setup_v6() create two namespaces and then configure them with
errexit enabled:

setup_v6() {
	set -e
	...
	setup_ns HOST_NS_V6 ROUTER_NS_V6
	...
	tc -n ${ROUTER_NS_V6} qdisc add dev ${ROUTER_INTF} clsact
	...
}

If an ip, tc or sysctl command fails after setup_ns() has succeeded, or the
script is interrupted, it exits without reaching cleanup() or cleanup_v6().
Neither the script nor lib.sh installs a trap, so the two namespaces, and the
veth pair if it was already created, stay behind.

setup_ns() gives the namespaces a random mktemp suffix, so the "start clean"
calls in the next run do not find them either.

Would an EXIT trap that calls cleanup_all_ns() from lib.sh work here?

>  	set +e

[ ... ]

> @@ -281,3 +283,5 @@ do
>  	help) echo "Test names: $TESTS"; exit 0;;

[Severity: Low]
Should the help) arm of the test dispatch loop in
arp_ndisc_untracked_subnets.sh also return $EXIT_STATUS?

The -t argument is assigned to TESTS without validation, so a list such as
-t "arp help" is accepted. If an ARP case prints [FAIL] and sets
EXIT_STATUS=1, the next iteration matches help) and runs exit 0. The script
then returns zero despite the failed test.

>  esac
>  done
> +
> +exit $EXIT_STATUS

[Severity: Medium]
Can a recorded failure still be lost if a later test case aborts during
setup?

setup() and setup_v6() in arp_ndisc_untracked_subnets.sh run with set -e, so
a failing command there ends the script with that command's own status and
this exit is never reached.

For example, setup_ns() in lib.sh returns 4 when a namespace cannot be
created:

	if ! ip netns add "${!ns_name}"; then
		echo "Failed to create namespace $ns_name"
		cleanup_ns "${ns_list[@]}"
		return $ksft_skip
	fi

With the default test order, this sequence looks possible:

arp_test_gratuitous()
   prints [FAIL], EXIT_STATUS=1
ndisc_test_untracked_advertisements()
   setup_v6()
      setup_ns() returns 4
      errexit ends the script with status 4

run_one() in kselftest/runner.sh then reports a skip:

	"$KSFT_SKIP")
		ktap_test_skip "$TEST_HDR_MSG";;
	"$KSFT_XFAIL")
		ktap_test_xfail "$TEST_HDR_MSG";;

Similarly, if an ip or tc command in setup() or setup_v6() exits with status
2, the run is reported as xfail. Both results are printed as "ok", so the
earlier [FAIL] is not counted.

Would an EXIT trap that merges the abort status with EXIT_STATUS, for example
using ksft_exit_status_merge(), or explicit handling of setup failures close
this gap?

[Severity: Low]
This is a pre-existing issue, but do the prerequisite checks in the main
section of arp_ndisc_untracked_subnets.sh still match the tools the script
uses?

All tests are skipped when tcpdump is missing, although nothing in the script
runs it any more:

	if [ ! -x "$(command -v tcpdump)" ]; then
		echo "SKIP: Could not run test without tcpdump tool"
		exit $ksft_skip
	fi

There is no check for tc, which setup_v6() needs. Without it, setup_v6()
aborts under set -e and the run is reported as a failure instead of a skip.

There is also no check for jq, which tc_rule_handle_stats_get() in lib.sh
needs. Without it, the packet counter always reads as empty and each ndisc
case waits for the full 15 second timeout.

Could the tcpdump check be replaced with checks for tc and jq?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224065001.652-1-goodmandqp%40gmail.com
